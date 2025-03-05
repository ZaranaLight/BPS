import 'package:app_settings/app_settings.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/api.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/widget/biometric_warning_dialog.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/auth/set_security_pin/api.dart';
import 'package:bps_mobile/service/biometric_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SetSecurityPinController extends GetxController {
  TextEditingController securityController = TextEditingController();
  TextEditingController confirmPinController = TextEditingController();

  String setPinError = "";
  bool loader = false;

  bool validation() {
    /// email & pwd
    if (securityController.text.trim().isEmpty) {
      setPinError = "set_your_pin".tr;
    } else if (securityController.text.length < 6) {
      setPinError = "please_enter_6_digit".tr;
    } else if (securityController.text.trim() !=
        confirmPinController.text.trim()) {
      setPinError = "confirm_not_matched".tr;
    } else {
      setPinError = "";
    }
    update(["set_security"]);
    return setPinError.isEmpty;
  }

  Future<void> confirmBtn() async {
    if (validation()) {
      await sendSecurityPin();
    }
  }

  /// set security pin api
  Future<bool> sendSecurityPin() async {
    loader = true;
    update(["set_security"]);

    final response = await SetPin.setSecurityPinApiFunction(
        pin: securityController.text.trim());

    loader = false;
    update(["set_security"]);

    if (response) {
      bool isSupported = await BiometricService.isDeviceSupported();
      if (!isSupported) {
        Get.offAll(() => const LoginScreen());
      } else {
        openBiometricDialog();
      }
      return true;
    } else {
      return false;
    }
  }

  void openBiometricDialog() {
    openBiometricWarningDialog(
      onEnableTap: () async {
        final bool isBiometricAdded = await BiometricService.isBiometricAdded();
        if (isBiometricAdded) {
          if(await BiometricService.openBioMetricAuth()){
            final result = await LoginWithPinApi.setBiometricAPI();
            if (result) {
              Get.offAll(() => const LoginScreen());
            } else {
              /// If set-biometric API returns error
              Get.offAll(() => const LoginScreen());
            }
          } else{
            Get.offAll(() => const LoginScreen());
            showCustomToast("Biometric Authentication Failed",error: true);
          }
        } else {
          await AppSettings.openAppSettings(type: AppSettingsType.security);
        }
      },
      onCancelTap: () {
        Get.offAll(() => const LoginScreen());
      },
    );
  }

  void onSecurityPinChange(String value){
    confirmPinController.clear();
  }
}
