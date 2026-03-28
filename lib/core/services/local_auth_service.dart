import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart'; // For debugPrint
import 'package:local_auth/local_auth.dart';

// --- Correct Federated Imports ---
// These provide the specialized UI messages for Android and iOS
// without needing the full platform-specific implementation packages.
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_ios/local_auth_ios.dart';

class LocalAuthService {
  static final LocalAuthentication _auth = LocalAuthentication();

  /// Check if the hardware supports biometrics
  static Future<bool> isBiometricAvailable() async {
    try {
      final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await _auth.isDeviceSupported();
      return canAuthenticate;
    } catch (e) {
      debugPrint("Check Biometrics Error: $e");
      return false;
    }
  }

  /// Trigger the biometric prompt with premium UI customization
  static Future<bool> authenticate() async {
    try {
      if (!await isBiometricAvailable()) return false;

      return await _auth.authenticate(
        localizedReason: 'Please authenticate to sign in to Flurzi Market',
        options: const AuthenticationOptions(
          stickyAuth: true,    // Essential for high-performance apps
          biometricOnly: true, // Forces "Elite" biometric-only feel
          useErrorDialogs: true,
        ),
        authMessages: const <AuthMessages>[
          AndroidAuthMessages(
            signInTitle: 'Flurzi Secure Login',
            biometricHint: 'Verify identity to continue',
            cancelButton: 'Use Password',
          ),
          IOSAuthMessages(
            cancelButton: 'Use Password',
          ),
        ],
      );
    } on PlatformException catch (e) {
      // Logic for handling specific lockout/enrollment states
      debugPrint("Biometric Auth Failure Code: ${e.code}");
      return false;
    }
  }
}