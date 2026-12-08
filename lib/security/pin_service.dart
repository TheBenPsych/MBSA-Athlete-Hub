import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

import '../data/database.dart';

/// PIN lock settings, stored as salted hashes in the local settings table.
/// The PIN itself is never saved.
class PinService {
  PinService(this.db);

  final AppDatabase db;

  static const _hashKey = 'pin_hash';
  static const _saltKey = 'pin_salt';
  static const _recoveryKey = 'pin_recovery_hash';

  /// Minutes away from the app before it locks again.
  static const int relockMinutes = 2;

  static bool isValidPin(String pin) => RegExp(r'^\d{4,8}$').hasMatch(pin);

  Future<bool> isEnabled() async {
    final h = await db.getSetting(_hashKey);
    return h != null && h.isNotEmpty;
  }

  String _hash(String salt, String value) =>
      sha256.convert(utf8.encode('$salt:$value')).toString();

  String _random(int length, String alphabet) {
    final r = Random.secure();
    return List.generate(
      length,
      (_) => alphabet[r.nextInt(alphabet.length)],
    ).join();
  }

  /// Turns the lock on with [pin]. Returns a one-time recovery code for
  /// the coach to write down.
  Future<String> setPin(String pin) async {
    final salt = _random(24, 'abcdefghijklmnopqrstuvwxyz0123456789');
    final code = _random(8, 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789');
    await db.setSetting(_saltKey, salt);
    await db.setSetting(_hashKey, _hash(salt, pin));
    await db.setSetting(_recoveryKey, _hash(salt, code));
    return '${code.substring(0, 4)}-${code.substring(4)}';
  }

  /// Changes the PIN and keeps the same recovery code.
  Future<void> changePin(String newPin) async {
    final salt = await db.getSetting(_saltKey) ?? '';
    await db.setSetting(_hashKey, _hash(salt, newPin));
  }

  Future<bool> verify(String pin) async {
    final salt = await db.getSetting(_saltKey);
    final hash = await db.getSetting(_hashKey);
    if (salt == null || hash == null) return true;
    return _hash(salt, pin) == hash;
  }

  Future<bool> verifyRecovery(String code) async {
    final salt = await db.getSetting(_saltKey);
    final hash = await db.getSetting(_recoveryKey);
    if (salt == null || hash == null) return false;
    final clean = code.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    return _hash(salt, clean) == hash;
  }

  Future<void> disable() async {
    await db.setSetting(_hashKey, '');
    await db.setSetting(_recoveryKey, '');
  }
}
