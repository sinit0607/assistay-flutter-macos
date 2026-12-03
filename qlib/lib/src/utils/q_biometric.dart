import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Result of a biometric authentication attempt.
///
/// Modeled on the other qlib utility results (e.g. [SensorResult],
/// `BleScanResult`) rather than the network [ApiResult]: biometrics is a
/// device interaction, not an HTTP call. [ApiResult] is generated per-project
/// from the CMS-mapped network surface, so embedding it inside a qlib utility
/// (which is not regenerated per project) is brittle.
class BiometricAuthResult {
  /// True when the user authenticated successfully within [maxAttempts].
  final bool authenticated;

  /// Number of attempts the flow ran. Always >= 1, <= [maxAttempts].
  final int attempts;

  /// Optional human-readable error. Non-null when [authenticated] is false
  /// AND the failure is actionable (e.g. "not enrolled", "hardware
  /// unavailable"). Null when the user simply cancelled or the flow ran out
  /// of attempts.
  final String? error;

  const BiometricAuthResult({
    required this.authenticated,
    required this.attempts,
    this.error,
  });

  /// Convenience: mirrors [ApiResult.isSuccess] so the action flow engine's
  /// `if (resultVar.isSuccess)` conditionals keep working without change.
  bool get isSuccess => authenticated && error == null;

  /// Convenience: mirrors [ApiResult.isFailure].
  bool get isFailure => !isSuccess;

  /// Mirrors [ApiResult.dataOrNull] so the action flow engine's
  /// `resultVar.dataOrNull?['attempts']` max-attempts branch keeps working.
  Map<String, dynamic>? get dataOrNull {
    if (!isSuccess) return null;
    return {'success': authenticated, 'attempts': attempts};
  }

  /// Mirrors [ApiResult.errorOrNull] so the action flow engine's
  /// `resultVar.errorOrNull ?? resultVar.dataOrNull` failure-branch
  /// data extraction keeps working without change.
  Object? get errorOrNull => error;
}

/// Biometric authentication (CMS `biometric_capture` action).
///
/// Private constructor — callers use the static [authenticate] method.
class QBiometric {
  QBiometric._();

  /// Authenticate the user with a device biometric.
  ///
  ///   [reasonText]        Localized prompt shown to the user.
  ///   [maxAttempts]       How many attempts before giving up (1..10).
  ///   [ifNotAvailable]    Message when the platform reports no biometric
  ///                       hardware at all.
  ///   [ifNotEnrolled]     Message when biometrics exist but the user has not
  ///                       enrolled any (Face/Touch/print).
  ///   [notEnrolledMessage]
  ///                       Message when the platform throws a `NotEnrolled`
  ///                       exception during the prompt.
  ///
  /// Returns a [BiometricAuthResult] whose [BiometricAuthResult.authenticated]
  /// and [BiometricAuthResult.attempts] fields are the source of truth for
  /// action-flow conditionals.
  static Future<BiometricAuthResult> authenticate({
    required String reasonText,
    required int maxAttempts,
    required String ifNotAvailable,
    required String ifNotEnrolled,
    required String notEnrolledMessage,
  }) async {
    final attemptsCap = maxAttempts.clamp(1, 10);
    final auth = LocalAuthentication();

    try {
      final canCheck = await auth.canCheckBiometrics;
      if (!canCheck) {
        return BiometricAuthResult(
          authenticated: false,
          attempts: 0,
          error: ifNotAvailable,
        );
      }

      final available = await auth.getAvailableBiometrics();
      if (available.isEmpty) {
        return BiometricAuthResult(
          authenticated: false,
          attempts: 0,
          error: ifNotEnrolled,
        );
      }

      var authenticated = false;
      var attempts = 0;
      while (attempts < attemptsCap && !authenticated) {
        attempts++;
        try {
          authenticated = await auth.authenticate(
            localizedReason: reasonText,
            biometricOnly: true,
            persistAcrossBackgrounding: true,
          );
        } on PlatformException catch (e) {
          if (e.code == 'NotEnrolled') {
            return BiometricAuthResult(
              authenticated: false,
              attempts: attempts,
              error: notEnrolledMessage,
            );
          }
          if (e.code == 'NotAvailable') {
            return BiometricAuthResult(
              authenticated: false,
              attempts: attempts,
              error: ifNotAvailable,
            );
          }
          rethrow;
        }
      }

      return BiometricAuthResult(
        authenticated: authenticated,
        attempts: attempts,
      );
    } catch (e) {
      return BiometricAuthResult(
        authenticated: false,
        attempts: 0,
        error: 'Biometric error: $e',
      );
    }
  }
}
