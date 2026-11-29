// Pure Dart (no Flutter imports) so tooling/license_tool.dart can share it.
import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import 'license_codec.dart';

/// Vendor-issued owner password reset.
///
/// The store's "Forgot password?" screen shows a **request code**:
/// the 16-hex Machine ID followed by an 8-hex random nonce, printed as
/// `XXXX-XXXX-XXXX-XXXX-NNNN-NNNN`. The vendor signs it with the license
/// private key and sends back a **reset code** `RESET1.<base64url sig>`.
///
/// A reset code only works on the machine it was made for, and only for the
/// pending request (the nonce is discarded once used), so an old code can't
/// be replayed. The signed message has its own prefix, so a reset signature
/// can never pass as a license and vice versa.
abstract final class OwnerResetCodec {
  static const prefix = 'RESET1';
  static const _domain = 'caskly-owner-reset-v1|';
  static final _algo = Ed25519();

  static String newNonce([Random? rng]) {
    final r = rng ?? Random.secure();
    return List.generate(4, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join().toUpperCase();
  }

  /// Request code for [machineId] + [nonce], grouped in fours.
  static String requestCode(String machineId, String nonce) => LicenseCodec.normaliseMachineId('$machineId$nonce');

  /// Normalised request code, or null if it isn't 24 hex digits.
  static String? parseRequest(String raw) {
    final norm = LicenseCodec.normaliseMachineId(raw);
    return norm.replaceAll('-', '').length == 24 ? norm : null;
  }

  /// The Machine ID part of a normalised request code.
  static String machineIdOf(String request) => request.substring(0, 19);

  static Future<String> sign(String request, SimpleKeyPair keyPair) async {
    final norm = parseRequest(request);
    if (norm == null) throw ArgumentError('Request code must be 24 hex digits.');
    final sig = await _algo.sign(utf8.encode('$_domain$norm'), keyPair: keyPair);
    return '$prefix.${base64Url.encode(sig.bytes).replaceAll('=', '')}';
  }

  static Future<bool> verify({required String request, required String code, required String publicKeyB64}) async {
    try {
      final norm = parseRequest(request);
      if (norm == null) return false;
      final parts = code.trim().replaceAll(RegExp(r'\s+'), '').split('.');
      if (parts.length != 2 || parts[0].toUpperCase() != prefix) return false;
      final s = parts[1];
      final sig = base64Url.decode(s.padRight((s.length + 3) ~/ 4 * 4, '='));
      final publicKey = SimplePublicKey(base64Decode(publicKeyB64), type: KeyPairType.ed25519);
      return await _algo.verify(utf8.encode('$_domain$norm'), signature: Signature(sig, publicKey: publicKey));
    } catch (_) {
      return false;
    }
  }
}
