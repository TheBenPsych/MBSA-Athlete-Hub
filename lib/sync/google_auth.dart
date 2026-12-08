import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis_auth/auth_io.dart' as gauth;
import 'package:http/http.dart' as http;

import '../data/database.dart';
import 'drive_store.dart';

/// Google sign-in ids, filled in at build time from GitHub Secrets
/// (see docs/google-sync-setup.md). They are empty in local test builds,
/// and then sync shows "not set up in this build".
const _desktopClientId = String.fromEnvironment('GOOGLE_DESKTOP_CLIENT_ID');
const _desktopClientSecret = String.fromEnvironment(
  'GOOGLE_DESKTOP_CLIENT_SECRET',
);
const _webClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');

const _scopes = [kDriveAppDataScope];

/// Saved on this device only (Windows): the Google sign-in so the coach
/// does not sign in every time.
const kGoogleCredentialsKey = 'sync_google_credentials';

class SignInCancelled implements Exception {
  const SignInCancelled();
  @override
  String toString() => 'Sign-in was cancelled.';
}

/// Signs in to Google and hands back an HTTP client that can reach the
/// app's hidden Drive folder. One version per platform.
abstract class GoogleAuth {
  /// True when this build has the Google ids it needs.
  bool get configured;

  /// Asks the coach to sign in (opens Google's page). Call from a button.
  Future<http.Client> signIn();

  /// Signs in quietly with the saved sign-in, or returns null.
  Future<http.Client?> restore();

  Future<void> signOut();

  static GoogleAuth forPlatform(AppDatabase db) {
    if (Platform.isAndroid) return AndroidGoogleAuth();
    return DesktopGoogleAuth(db);
  }
}

/// Windows (and other desktops): opens Google's sign-in page in the browser,
/// which hands the answer back to the app on this computer only.
class DesktopGoogleAuth implements GoogleAuth {
  DesktopGoogleAuth(this.db);

  final AppDatabase db;

  static final _clientId = gauth.ClientId(
    _desktopClientId,
    _desktopClientSecret,
  );

  @override
  bool get configured => _desktopClientId.isNotEmpty;

  @override
  Future<http.Client> signIn() async {
    final base = http.Client();
    final creds = await gauth
        .obtainAccessCredentialsViaUserConsent(
          _clientId,
          _scopes,
          base,
          _openGooglePage,
        )
        .timeout(
          const Duration(minutes: 5),
          onTimeout: () => throw const SignInCancelled(),
        );
    await _save(creds);
    return _wrap(creds, base);
  }

  @override
  Future<http.Client?> restore() async {
    final raw = await db.getSetting(kGoogleCredentialsKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final creds = gauth.AccessCredentials.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      if (creds.refreshToken == null) return null;
      return _wrap(creds, http.Client());
    } catch (_) {
      return null;
    }
  }

  http.Client _wrap(gauth.AccessCredentials creds, http.Client base) {
    final client = gauth.autoRefreshingClient(_clientId, creds, base);
    client.credentialUpdates.listen(_save);
    return client;
  }

  Future<void> _save(gauth.AccessCredentials creds) =>
      db.setSetting(kGoogleCredentialsKey, jsonEncode(creds.toJson()));

  @override
  Future<void> signOut() => db.setSetting(kGoogleCredentialsKey, '');

  static void _openGooglePage(String url) {
    if (!url.startsWith('https://accounts.google.com/')) return;
    if (Platform.isWindows) {
      Process.start('rundll32', [
        'url.dll,FileProtocolHandler',
        url,
      ], mode: ProcessStartMode.detached);
    } else if (Platform.isMacOS) {
      Process.start('open', [url], mode: ProcessStartMode.detached);
    } else {
      Process.start('xdg-open', [url], mode: ProcessStartMode.detached);
    }
  }
}

/// Android: uses the phone's own Google account picker.
class AndroidGoogleAuth implements GoogleAuth {
  static Future<void>? _init;

  Future<void> _ready() => _init ??= GoogleSignIn.instance.initialize(
    serverClientId: _webClientId.isEmpty ? null : _webClientId,
  );

  @override
  bool get configured => _webClientId.isNotEmpty;

  @override
  Future<http.Client> signIn() async {
    await _ready();
    final GoogleSignInAccount account;
    try {
      account = await GoogleSignIn.instance.authenticate(scopeHint: _scopes);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const SignInCancelled();
      }
      rethrow;
    }
    final auth = await account.authorizationClient.authorizeScopes(_scopes);
    return _BearerClient(auth.accessToken);
  }

  @override
  Future<http.Client?> restore() async {
    await _ready();
    try {
      final account = await GoogleSignIn.instance
          .attemptLightweightAuthentication();
      if (account == null) return null;
      final auth = await account.authorizationClient.authorizationForScopes(
        _scopes,
      );
      if (auth == null) return null;
      return _BearerClient(auth.accessToken);
    } on GoogleSignInException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    await _ready();
    await GoogleSignIn.instance.signOut();
  }
}

/// Adds the Google access token to every request.
class _BearerClient extends http.BaseClient {
  _BearerClient(this.token);
  final String token;
  final _inner = http.Client();

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.headers['Authorization'] = 'Bearer $token';
    return _inner.send(request);
  }

  @override
  void close() => _inner.close();
}
