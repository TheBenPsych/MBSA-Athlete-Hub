import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';

import '../data/database.dart';
import 'update_info.dart';

/// Settings keys (saved in the app's own key/value settings table).
const kAutoUpdateKey =
    'update_auto_check'; // 'on' / 'off'; missing = not asked yet
const kLastUpdateCheckKey = 'update_last_check'; // ISO date-time

/// Result of asking GitHub for the latest release.
class UpdateCheck {
  const UpdateCheck({required this.currentVersion, this.release, this.error});

  final String currentVersion;
  final ReleaseInfo? release;
  final String? error;

  bool get hasUpdate =>
      release != null && isNewerVersion(release!.version, currentVersion);
}

/// What the app can do with an update on this device.
enum InstallMode {
  /// Download the installer/APK and start it from inside the app.
  inApp,

  /// Open the release page in the browser (portable Windows copy, or a
  /// platform without in-app install).
  browser,
}

/// Checks GitHub Releases, downloads the update and starts the installer.
class Updater {
  Updater(this.db);

  final AppDatabase db;

  static const _channel = MethodChannel('mbsa/updater');
  static const _userAgent = 'MBSA-Athlete-Hub-updater';

  Future<bool?> autoCheckSetting() async {
    final raw = await db.getSetting(kAutoUpdateKey);
    if (raw == null) return null;
    return raw == 'on';
  }

  Future<void> setAutoCheck(bool on) =>
      db.setSetting(kAutoUpdateKey, on ? 'on' : 'off');

  Future<DateTime?> lastCheck() async {
    final raw = await db.getSetting(kLastUpdateCheckKey);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  static Future<String> currentVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      return info.version;
    } catch (_) {
      return '0.0.0';
    }
  }

  /// Asks GitHub for the latest release. Sends no athlete data.
  Future<UpdateCheck> check() async {
    final current = await currentVersion();
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 15);
    try {
      final req = await client.getUrl(Uri.parse(kLatestReleaseApiUrl));
      req.headers
        ..set(HttpHeaders.userAgentHeader, _userAgent)
        ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json');
      final res = await req.close().timeout(const Duration(seconds: 20));
      final body = await res.transform(utf8.decoder).join();
      if (res.statusCode == 404) {
        return UpdateCheck(currentVersion: current, error: 'No releases yet.');
      }
      if (res.statusCode != 200) {
        return UpdateCheck(
          currentVersion: current,
          error:
              'GitHub answered with code ${res.statusCode}. Try again later.',
        );
      }
      final json = jsonDecode(body);
      final release = json is Map<String, dynamic>
          ? ReleaseInfo.fromGitHubJson(json)
          : null;
      await db.setSetting(
        kLastUpdateCheckKey,
        DateTime.now().toIso8601String(),
      );
      return UpdateCheck(currentVersion: current, release: release);
    } on SocketException {
      return UpdateCheck(
        currentVersion: current,
        error: 'No internet connection.',
      );
    } on TimeoutException {
      return UpdateCheck(
        currentVersion: current,
        error: 'GitHub took too long to answer.',
      );
    } catch (_) {
      return UpdateCheck(
        currentVersion: current,
        error: 'Could not check for updates.',
      );
    } finally {
      client.close(force: true);
    }
  }

  static UpdateTarget? get target {
    if (Platform.isWindows) return UpdateTarget.windowsInstaller;
    if (Platform.isAndroid) return UpdateTarget.androidApk;
    return null;
  }

  /// Installed copies (made by the Setup .exe) can update themselves.
  /// Portable copies and other platforms open the download page instead.
  static InstallMode get installMode {
    if (Platform.isAndroid) return InstallMode.inApp;
    if (Platform.isWindows) {
      final dir = File(Platform.resolvedExecutable).parent.path;
      final installed = File('$dir${Platform.pathSeparator}unins000.exe');
      return installed.existsSync() ? InstallMode.inApp : InstallMode.browser;
    }
    return InstallMode.browser;
  }

  /// Downloads [asset] into the app's temporary folder, reporting progress
  /// from 0 to 1. Checks the file's fingerprint (SHA-256) when GitHub gives one.
  Future<File> download(
    ReleaseAsset asset, {
    void Function(double progress)? onProgress,
    bool Function()? isCancelled,
  }) async {
    if (!asset.url.startsWith(kAllowedDownloadPrefix)) {
      throw const UpdateException('That download is not from MBSA releases.');
    }
    final tmp = await getTemporaryDirectory();
    final folder = Directory('${tmp.path}${Platform.pathSeparator}updates');
    if (folder.existsSync()) folder.deleteSync(recursive: true);
    folder.createSync(recursive: true);
    final file = File('${folder.path}${Platform.pathSeparator}${asset.name}');

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20);
    try {
      final req = await client.getUrl(Uri.parse(asset.url));
      req.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      final res = await req.close();
      if (res.statusCode != 200) {
        throw UpdateException('Download failed (code ${res.statusCode}).');
      }
      final total = res.contentLength > 0 ? res.contentLength : asset.size;
      final sink = file.openWrite();
      final hashOut = _DigestSink();
      final hasher = sha256.startChunkedConversion(hashOut);
      var received = 0;
      try {
        await for (final chunk in res) {
          if (isCancelled?.call() ?? false) {
            throw const UpdateException('Download cancelled.');
          }
          sink.add(chunk);
          hasher.add(chunk);
          received += chunk.length;
          if (total > 0) onProgress?.call(received / total);
        }
      } finally {
        await sink.close();
        hasher.close();
      }
      final expected = asset.sha256;
      if (expected != null && hashOut.value.toString() != expected) {
        file.deleteSync();
        throw const UpdateException(
          'The download was damaged (fingerprint did not match). Try again.',
        );
      }
      return file;
    } on SocketException {
      throw const UpdateException('The internet connection dropped.');
    } finally {
      client.close(force: true);
    }
  }

  /// Starts the installer. On Windows the app closes so the files can be
  /// replaced, and the new version opens by itself when done.
  Future<void> install(File file) async {
    if (Platform.isWindows) {
      await Process.start(file.path, const [
        '/SILENT',
        '/SP-',
        '/NOCANCEL',
        '/CLOSEAPPLICATIONS',
      ], mode: ProcessStartMode.detached);
      exit(0);
    }
    if (Platform.isAndroid) {
      final allowed =
          await _channel.invokeMethod<bool>('canInstallPackages') ?? false;
      if (!allowed) {
        await _channel.invokeMethod<void>('openInstallPermissionSettings');
        throw const UpdateException(
          'Allow "Install unknown apps" for MBSA Athlete Hub, then come back '
          'and tap Install again.',
        );
      }
      await _channel.invokeMethod<void>('installApk', {'path': file.path});
      return;
    }
    throw const UpdateException('Updating is not supported on this device.');
  }

  /// Opens a web page in the default browser.
  static Future<void> openInBrowser(String url) async {
    if (!url.startsWith('https://github.com/')) return;
    if (Platform.isWindows) {
      await Process.start('rundll32', [
        'url.dll,FileProtocolHandler',
        url,
      ], mode: ProcessStartMode.detached);
    } else if (Platform.isAndroid) {
      await _channel.invokeMethod<void>('openUrl', {'url': url});
    } else if (Platform.isMacOS) {
      await Process.start('open', [url], mode: ProcessStartMode.detached);
    } else if (Platform.isLinux) {
      await Process.start('xdg-open', [url], mode: ProcessStartMode.detached);
    }
  }
}

class UpdateException implements Exception {
  const UpdateException(this.message);
  final String message;
  @override
  String toString() => message;
}

class _DigestSink implements Sink<Digest> {
  Digest? _value;
  Digest get value => _value!;
  @override
  void add(Digest data) => _value = data;
  @override
  void close() {}
}
