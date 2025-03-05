import 'dart:convert';

import 'package:app_settings/app_settings.dart';
import 'package:bps_mobile/common/encryptions.dart';
import 'package:bps_mobile/common/widget/common_dialog.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/common/widget/success_dialog.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/api.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/enter_security_pin_screen.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/widget/biometric_warning_dialog.dart';
import 'package:bps_mobile/screens/auth/forgot_pin/forgot_pin_code_dialog.dart';
import 'package:bps_mobile/screens/auth/forgot_pin/raise_complain_dialog.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/dashboard/dashboard_screen.dart';
import 'package:bps_mobile/screens/pay/payment_success.dart';
import 'package:bps_mobile/service/biometric_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EnterSecurityPinController extends GetxController {
  TextEditingController securityController = TextEditingController();
  bool loader = false;
  String pinErrorText = "";
  bool isBiometric = false;
  PinScreenFrom from = PinScreenFrom.auth;

  void checkBiometricFun({required bool isBio}) {
    isBiometric = isBio;
  }

  Future<void> onForgotOtpTap({required BuildContext context}) async {
    if (isBiometric) {
      loader = true;
      update(['enter_security']);
      if (await BiometricService.openBioMetricAuth()) {
        final bodyData = {
          'email': PrefService.getString(PrefKeys.userEmail),
          'isBiometricMatch': true
        };

        // Call encryptText and store the encrypted result
        String encryptedData = encryptText(jsonEncode(bodyData));

        final result =
            await LoginWithPinApi.forgotPinApi(encryptedString: encryptedData);
        if (result) {
          commonCustomDialog(child: const ForgotPinCodeDialog());
        } else {
          commonCustomDialog(child: const RaiseComplainDialog());
        }
      } else {
        commonCustomDialog(child: const RaiseComplainDialog());
      }
      loader = false;
      update(['enter_security']);
    } else {
      commonCustomDialog(child: const RaiseComplainDialog());
    }
  }

  bool validation() {
    if (securityController.text.isEmpty) {
      pinErrorText = "please_enter_your_pin".tr;
    } else if (securityController.text.length < 6) {
      pinErrorText = "please_enter_6_digit".tr;
    } else {
      pinErrorText = "";
    }
    update(["enter_security"]);
    return pinErrorText.isEmpty;
  }

  Future<void> onSubmitTap() async {
    if (validation()) {
      if (from == PinScreenFrom.auth) {
        loader = true;
        update(["enter_security"]);
        await checkSecurityPin();
        loader = false;
        update(["enter_security"]);
      } else {
        if (from == PinScreenFrom.pay) {
          Get.to(() => const PaymentSuccess());
        } else {
          openSuccessDialog(
              title: "${"successful".tr}!",
              content: "success_message".tr,
              onSubmitTap: () {
                Get.until((route) => Get.currentRoute == '/DashboardScreen');
              },
              submitText: "Done");
        }
      }
    }
  }

  Future<bool> checkSecurityPin() async {
    final response = await LoginWithPinApi.enterSecurityPinApiFunction(
        pin: securityController.text.trim());
    if (response?.status == "SUCCESS") {
      showCustomToast(response?.message ?? "");
      bool isSupported = await BiometricService.isDeviceSupported();
      if (!isSupported) {
        Get.offAll(() => const DashboardScreen());
      } else {
        final bool isBiometricAdded = await BiometricService.isBiometricAdded();
        if (isBiometricAdded &&
            PrefService.getBool(PrefKeys.isBiometricEnable)) {
          if (response?.data?.isBiometricSetup == true) {
            Get.offAll(() => const DashboardScreen());
            await PrefService.set(PrefKeys.isBiometricEnable, true);
          } else {
            final result = await LoginWithPinApi.setBiometricAPI();
            if (result) {
              Get.offAll(() => const DashboardScreen());
            } else {
              /// If set-biometric API returns error
              Get.offAll(() => const DashboardScreen());
            }
          }
        } else {
          openBiometricDialog();
        }
      }
      return true;
    } else {
      return false;
    }
  }

  void openBiometricDialog() {
    openBiometricWarningDialog(
      onEnableTap: () async {
        Get.back();
        if (!PrefService.getBool(PrefKeys.isBiometricEnable)) {
          if (await BiometricService.openBioMetricAuth()) {
            Get.offAll(() => const DashboardScreen());
            await PrefService.set(PrefKeys.isBiometricEnable, true);
          } else {
            Get.offAll(() => const LoginScreen());
          }
        } else {
          await AppSettings.openAppSettings(type: AppSettingsType.security);
        }
      },
      onCancelTap: () {
        Get.offAll(() => const DashboardScreen());
      },
    );
  }
}
