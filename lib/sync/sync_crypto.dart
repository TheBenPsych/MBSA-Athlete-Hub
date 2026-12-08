import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// First bytes of every sync file, so the app can tell it is ours.
const _magic = 'MBSASYNC1\n';

/// How hard the passphrase is stretched into a key. Higher is slower to guess.
const kDefaultKdfIterations = 310000;

/// The key made from the coach's sync passphrase, plus the settings used to
/// make it. The salt and iteration count are stored (not secret) in the sync
/// file so the other device can make the same key from the same passphrase.
class SyncKey {
  const SyncKey({
    required this.keyBytes,
    required this.salt,
    required this.iterations,
  });

  final List<int> keyBytes;
  final List<int> salt;
  final int iterations;

  static Future<SyncKey> fromPassphrase(
    String passphrase, {
    List<int>? salt,
    int iterations = kDefaultKdfIterations,
  }) async {
    final useSalt = salt ?? _randomBytes(16);
    final kdf = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: 256,
    );
    final key = await kdf.deriveKeyFromPassword(
      password: passphrase,
      nonce: useSalt,
    );
    return SyncKey(
      keyBytes: await key.extractBytes(),
      salt: useSalt,
      iterations: iterations,
    );
  }

  /// Saved on this device only, so the passphrase is not asked every time.
  String encode() => jsonEncode({
    'k': base64Encode(keyBytes),
    's': base64Encode(salt),
    'i': iterations,
  });

  static SyncKey? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return SyncKey(
        keyBytes: base64Decode(m['k'] as String),
        salt: base64Decode(m['s'] as String),
        iterations: m['i'] as int,
      );
    } catch (_) {
      return null;
    }
  }

  bool sameSaltAs(SyncFileHeader header) =>
      iterations == header.iterations &&
      base64Encode(salt) == base64Encode(header.salt);
}

/// The readable (not secret) start of a sync file.
class SyncFileHeader {
  const SyncFileHeader({required this.salt, required this.iterations});
  final List<int> salt;
  final int iterations;
}

class WrongPassphraseException implements Exception {
  const WrongPassphraseException();
  @override
  String toString() => 'That passphrase does not match the synced data.';
}

class NotASyncFileException implements Exception {
  const NotASyncFileException();
  @override
  String toString() => 'The file in Google Drive is not MBSA sync data.';
}

final _aes = AesGcm.with256bits();

/// Compresses and locks [data] with [key] (AES-256-GCM). Only someone with
/// the passphrase can read or change it without being detected.
Future<Uint8List> encryptSnapshot(
  Map<String, Object?> data,
  SyncKey key,
) async {
  final plain = gzip.encode(utf8.encode(jsonEncode(data)));
  final box = await _aes.encrypt(
    plain,
    secretKey: SecretKey(key.keyBytes),
    nonce: _aes.newNonce(),
    aad: utf8.encode(_magic),
  );
  final header = utf8.encode(
    '${jsonEncode({'kdf': 'pbkdf2-sha256', 'iter': key.iterations, 'salt': base64Encode(key.salt)})}\n',
  );
  return Uint8List.fromList([
    ...utf8.encode(_magic),
    ...header,
    ...box.concatenation(),
  ]);
}

/// Reads the not-secret header, to know which salt the file was locked with.
SyncFileHeader readHeader(List<int> file) {
  final magic = utf8.encode(_magic);
  if (file.length < magic.length + 2) throw const NotASyncFileException();
  for (var i = 0; i < magic.length; i++) {
    if (file[i] != magic[i]) throw const NotASyncFileException();
  }
  final end = file.indexOf(10, magic.length);
  if (end < 0) throw const NotASyncFileException();
  try {
    final m = jsonDecode(
      utf8.decode(file.sublist(magic.length, end)),
    ) as Map<String, dynamic>;
    return SyncFileHeader(
      salt: base64Decode(m['salt'] as String),
      iterations: m['iter'] as int,
    );
  } catch (_) {
    throw const NotASyncFileException();
  }
}

/// Unlocks a file made by [encryptSnapshot].
Future<Map<String, dynamic>> decryptSnapshot(
  List<int> file,
  SyncKey key,
) async {
  final magic = utf8.encode(_magic);
  readHeader(file);
  final end = file.indexOf(10, magic.length);
  final body = file.sublist(end + 1);
  final box = SecretBox.fromConcatenation(
    body,
    nonceLength: _aes.nonceLength,
    macLength: _aes.macAlgorithm.macLength,
  );
  final List<int> plain;
  try {
    plain = await _aes.decrypt(
      box,
      secretKey: SecretKey(key.keyBytes),
      aad: magic,
    );
  } on SecretBoxAuthenticationError {
    throw const WrongPassphraseException();
  }
  return jsonDecode(utf8.decode(gzip.decode(plain))) as Map<String, dynamic>;
}

List<int> _randomBytes(int n) {
  final r = Random.secure();
  return List<int>.generate(n, (_) => r.nextInt(256));
}
