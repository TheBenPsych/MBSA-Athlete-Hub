import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

/// Name of the one file the app keeps in Google Drive.
const kSyncFileName = 'mbsa-athlete-hub-sync.bin';

/// The only Google permission the app asks for: its own hidden folder in
/// Drive. It cannot see any of the coach's other Drive files.
const kDriveAppDataScope = 'https://www.googleapis.com/auth/drive.appdata';

class DriveException implements Exception {
  const DriveException(this.message, [this.statusCode]);
  final String message;
  final int? statusCode;
  @override
  String toString() => message;
}

/// Reads and writes the sync file in the hidden "app data" folder of the
/// coach's own Google Drive, using an already signed-in [client].
class DriveStore {
  DriveStore(this.client);

  final http.Client client;

  static final _api = Uri.parse('https://www.googleapis.com/drive/v3/');
  static final _upload = Uri.parse(
    'https://www.googleapis.com/upload/drive/v3/',
  );

  /// The signed-in Google account's email, shown in Settings.
  Future<String?> accountEmail() async {
    final res = await client.get(
      _api.resolve('about?fields=user(emailAddress)'),
    );
    _check(res);
    final m = jsonDecode(res.body) as Map<String, dynamic>;
    return (m['user'] as Map<String, dynamic>?)?['emailAddress'] as String?;
  }

  /// Id of the sync file, or null if this account has none yet.
  Future<String?> findFile() async {
    final q = Uri.encodeQueryComponent("name = '$kSyncFileName'");
    final res = await client.get(
      _api.resolve(
        'files?spaces=appDataFolder&q=$q&fields=files(id,modifiedTime)'
        '&orderBy=modifiedTime desc&pageSize=10',
      ),
    );
    _check(res);
    final files =
        (jsonDecode(res.body) as Map<String, dynamic>)['files'] as List? ?? [];
    if (files.isEmpty) return null;
    return (files.first as Map<String, dynamic>)['id'] as String;
  }

  Future<Uint8List> download(String fileId) async {
    final res = await client.get(_api.resolve('files/$fileId?alt=media'));
    _check(res);
    return res.bodyBytes;
  }

  /// Creates the file (when [fileId] is null) or replaces its contents.
  Future<String> upload(Uint8List bytes, {String? fileId}) async {
    if (fileId != null) {
      final res = await client.patch(
        _upload.resolve('files/$fileId?uploadType=media'),
        headers: {'Content-Type': 'application/octet-stream'},
        body: bytes,
      );
      _check(res);
      return fileId;
    }
    const boundary = 'mbsa-sync-boundary';
    final meta = jsonEncode({
      'name': kSyncFileName,
      'parents': ['appDataFolder'],
    });
    final body = <int>[
      ...utf8.encode(
        '--$boundary\r\nContent-Type: application/json; charset=UTF-8\r\n\r\n'
        '$meta\r\n--$boundary\r\nContent-Type: application/octet-stream\r\n\r\n',
      ),
      ...bytes,
      ...utf8.encode('\r\n--$boundary--'),
    ];
    final res = await client.post(
      _upload.resolve('files?uploadType=multipart&fields=id'),
      headers: {'Content-Type': 'multipart/related; boundary=$boundary'},
      body: body,
    );
    _check(res);
    return (jsonDecode(res.body) as Map<String, dynamic>)['id'] as String;
  }

  Future<void> delete(String fileId) async {
    final res = await client.delete(_api.resolve('files/$fileId'));
    if (res.statusCode == 404) return;
    _check(res);
  }

  void _check(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) return;
    if (res.statusCode == 401 || res.statusCode == 403) {
      throw DriveException(
        'Google sign-in has expired or was removed. Sign in again.',
        res.statusCode,
      );
    }
    throw DriveException(
      'Google Drive problem (error ${res.statusCode}). Try again later.',
      res.statusCode,
    );
  }
}
