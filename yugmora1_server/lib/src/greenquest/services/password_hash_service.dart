import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Pure-Dart cryptographic password & verification-code hashing using
/// PBKDF2-HMAC-SHA256 and salted SHA-256 via `package:crypto`.
///
/// Requires zero native DLLs, so it runs reliably even when OS Application
/// Control / Device Guard blocks native Argon2 binaries.
class PasswordHashService {
  PasswordHashService._();

  static const String prefix = r'$pbkdf2-sha256$';
  static const int defaultIterations = 65000;
  static final Random _rng = Random.secure();

  /// Hashes [password] with a 16-byte cryptographic salt and [pepper].
  /// Format: `$pbkdf2-sha256$65000$<base64Salt>$<base64DerivedKey>`
  static String hashPassword({
    required String password,
    required String pepper,
  }) {
    final salt = Uint8List.fromList(
      List<int>.generate(16, (_) => _rng.nextInt(256)),
    );
    final dk = _pbkdf2HmacSha256(
      password: utf8.encode('$password:$pepper'),
      salt: salt,
      iterations: defaultIterations,
      keyLength: 32,
    );
    return '$prefix$defaultIterations\$${base64Encode(salt)}\$${base64Encode(dk)}';
  }

  /// Verifies [password] against a stored `$pbkdf2-sha256$...` hash string
  /// using constant-time byte comparison.
  static bool verifyPassword({
    required String password,
    required String pepper,
    required String storedHash,
  }) {
    if (!storedHash.startsWith(prefix)) return false;
    final parts = storedHash.split(r'$');
    // ['', 'pbkdf2-sha256', '<iters>', '<saltB64>', '<hashB64>']
    if (parts.length != 5) return false;
    final iterations = int.tryParse(parts[2]);
    if (iterations == null || iterations < 1000) return false;

    try {
      final salt = base64Decode(parts[3]);
      final expected = base64Decode(parts[4]);
      final actual = _pbkdf2HmacSha256(
        password: utf8.encode('$password:$pepper'),
        salt: salt,
        iterations: iterations,
        keyLength: expected.length,
      );
      return constantTimeEquals(actual, expected);
    } catch (_) {
      return false;
    }
  }

  /// Hashes a short-lived 6-digit verification code with a random salt + pepper.
  static String hashVerificationCode({
    required String email,
    required String code,
    required String pepper,
  }) {
    final salt = base64Encode(
      List<int>.generate(12, (_) => _rng.nextInt(256)),
    );
    final digest = sha256
        .convert(utf8.encode('${email.toLowerCase()}:$code:$salt:$pepper'))
        .toString();
    return '$salt:$digest';
  }

  /// Verifies a 6-digit verification code against [storedHash].
  static bool verifyCode({
    required String email,
    required String code,
    required String pepper,
    required String storedHash,
  }) {
    final idx = storedHash.indexOf(':');
    if (idx <= 0) return false;
    final salt = storedHash.substring(0, idx);
    final expectedHex = storedHash.substring(idx + 1);
    final actualHex = sha256
        .convert(utf8.encode('${email.toLowerCase()}:$code:$salt:$pepper'))
        .toString();
    return constantTimeEquals(
      utf8.encode(actualHex),
      utf8.encode(expectedHex),
    );
  }

  /// Constant-time comparison to prevent timing side-channels.
  static bool constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  static Uint8List _pbkdf2HmacSha256({
    required List<int> password,
    required List<int> salt,
    required int iterations,
    required int keyLength,
  }) {
    final hmac = Hmac(sha256, password);
    const hashLen = 32;
    final blockCount = (keyLength + hashLen - 1) ~/ hashLen;
    final out = BytesBuilder(copy: false);

    for (var block = 1; block <= blockCount; block++) {
      final blockInput = Uint8List(salt.length + 4)
        ..setRange(0, salt.length, salt)
        ..[salt.length] = (block >> 24) & 0xff
        ..[salt.length + 1] = (block >> 16) & 0xff
        ..[salt.length + 2] = (block >> 8) & 0xff
        ..[salt.length + 3] = block & 0xff;

      var u = Uint8List.fromList(hmac.convert(blockInput).bytes);
      final t = Uint8List.fromList(u);
      for (var i = 1; i < iterations; i++) {
        u = Uint8List.fromList(hmac.convert(u).bytes);
        for (var j = 0; j < hashLen; j++) {
          t[j] ^= u[j];
        }
      }
      out.add(t);
    }

    final full = out.takeBytes();
    return Uint8List.sublistView(full, 0, keyLength);
  }
}
