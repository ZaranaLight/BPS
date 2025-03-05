import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

class BiometricService {
  static Future<bool> openBioMetricAuth() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();

      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final list = await auth.getAvailableBiometrics();
      if (canAuthenticateWithBiometrics && list.isEmpty) {
        return false;
      } else if (list.isNotEmpty) {
        final bool didAuthenticate = await auth.authenticate(
          localizedReason: 'Login with biometric',
          options: const AuthenticationOptions(
              useErrorDialogs: false, biometricOnly: true),
        );

        return didAuthenticate;
      } else {
        debugPrint("Note::=====> Fingerprint is not available");
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return false;
  }

  static Future<bool> isDeviceSupported() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();

      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      return canAuthenticateWithBiometrics;
    } catch (e) {
      debugPrint(e.toString());
    }
    return false;
  }

  static Future<bool> isBiometricAdded() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();

      final list = await auth.getAvailableBiometrics();
      return list.isNotEmpty;
    } catch (e) {
      debugPrint(e.toString());
    }
    return false;
  }
}
