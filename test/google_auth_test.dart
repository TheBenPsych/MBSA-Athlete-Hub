import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mbsa_athlete_hub/data/database.dart';
import 'package:mbsa_athlete_hub/sync/google_auth.dart';

void main() {
  test(
    'Windows sign-in listens on 127.0.0.1 and ignores stray requests',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      final opened = Completer<Uri>();
      DesktopGoogleAuth.debugOpenUrl = (url) => opened.complete(Uri.parse(url));
      addTearDown(() async {
        DesktopGoogleAuth.debugOpenUrl = null;
        await db.close();
      });

      final signIn = DesktopGoogleAuth(db).signIn();
      final url = await opened.future;
      final redirect = Uri.parse(url.queryParameters['redirect_uri']!);
      expect(redirect.host, '127.0.0.1');
      expect(url.queryParameters['code_challenge_method'], 'S256');

      final client = HttpClient();
      addTearDown(client.close);
      Future<int> get(Uri uri) async {
        final res = await (await client.getUrl(uri)).close();
        await res.drain<void>();
        return res.statusCode;
      }

      // A stray request (like a favicon) is ignored and the app keeps waiting.
      expect(await get(redirect.replace(path: '/favicon.ico')), 404);
      // A wrong state is ignored too.
      expect(
        await get(
          redirect.replace(queryParameters: {'state': 'x', 'code': 'c'}),
        ),
        404,
      );
      // The coach pressing Cancel on Google's page ends sign-in quietly.
      final cancelled = expectLater(signIn, throwsA(isA<SignInCancelled>()));
      expect(
        await get(
          redirect.replace(
            queryParameters: {
              'state': url.queryParameters['state']!,
              'error': 'access_denied',
            },
          ),
        ),
        500,
      );
      await cancelled;
    },
  );
}
