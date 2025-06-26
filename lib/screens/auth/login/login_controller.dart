import 'dart:convert';

import 'package:app_settings/app_settings.dart';
import 'package:bps_mobile/common/encryptions.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/enter_security_pin_screen.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/widget/biometric_warning_dialog.dart';
import 'package:bps_mobile/screens/auth/login/api.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_arg_model.dart';
import 'package:bps_mobile/screens/auth/otp_verification/otp_verification_screen.dart';
import 'package:bps_mobile/service/biometric_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController(text: "hiren.godhasara+12@gmail.com");
  String phoneNumberError = "";
  String emailAddressError = "";
  bool loader = false;
  int selectedTab = 0;
  bool isBioMetricLoading = false;
  bool skipTabBar = false;

  Country country = Country.from(json: {
    "e164_cc": "41",
    "iso2_cc": "CH",
    "e164_sc": 0,
    "geographic": true,
    "level": 1,
    "name": "Switzerland",
    "example": "9123456789",
    "display_name": "Switzerland (CH) [+41]",
    "full_example_with_plus_sign": "+41741234567",
    "display_name_no_e164_cc": "Switzerland (CH)",
    "e164_key": "41-CH-0",
  });

  void selectCountry({required Country data}) {
    country = data;
    update(["login"]);
  }

  void onPhoneNumberChange(String value) {
    emailController.clear();
  }

  void onEmailChange(String value) {
    phoneNumberController.clear();
  }

  bool validation() {
    /// Phone number Validation
    if (emailController.text.isEmpty) {
      if (phoneNumberController.text.trim().isEmpty) {
        phoneNumberError = "phone_number_error".tr;
      } else if (phoneNumberController.text.length <= 9) {
        phoneNumberError = "valid_phone_number_error".tr;
      } else if (phoneNumberController.text.length >= 15) {
        phoneNumberError = "valid_phone_number_error".tr;
      } else {
        phoneNumberError = "";
      }
    } else {
      phoneNumberError = "";
    }

    /// Email Validation
    if (phoneNumberController.text.isEmpty && emailController.text.isNotEmpty) {
      if (emailController.text.trim().isEmpty) {
        emailAddressError = "email_error".tr;
      } else if (!GetUtils.isEmail(emailController.text.trim())) {
        emailAddressError = "email_validation".tr;
      } else {
        emailAddressError = "";
      }
    } else {
      emailAddressError = "";
    }

    update(['login']);
    return (emailAddressError.isEmpty && phoneNumberError.isEmpty);
  }

  /// create account onTap
  Future<void> onLoginTap() async {
    if (validation()) {
      if (await loginApi()) {
        Get.to(
          () => OtpVerificationScreen(
            fromLoginScreen: true,
            otpVerificationArgModel: OtpVerificationArgModel(
                email: emailController.text.trim(),
                phoneNumber: phoneNumberController.text.trim(),
                phoneNoCC: "+${country.phoneCode}",
                typeOfLogin:
                    emailController.text.isEmpty ? "phoneNo" : "email"),
          ),
        );
      }
    }
  }

  Future<void> onTabChange(int index) async {
    selectedTab = index;
    update(['login']);
    if (index == 1 && PrefService.getString(PrefKeys.userEmail).isNotEmpty) {
      await openBioMetricWindow();
    }
  }

  Future<void> openBioMetricWindow() async {
    isBioMetricLoading = true;
    update(['login']);
    bool result = await BiometricService.openBioMetricAuth();
    isBioMetricLoading = false;
    update(['login']);
    if (result) {
      loader = true;
      update(['login']);

      final bodyData = {
        'email': PrefService.getString(PrefKeys.userEmail),
        'isBiometricMatch': true
      };

      // Call encryptText and store the encrypted result
      final model = await LoginApiRepository.loginBiometricApi(
          encryptedString: encryptText(jsonEncode(bodyData)));

      if (model != null) {
        Get.offAll(() => EnterSecurityPinScreen(
              isBiometric: model.data?.isBiometricSetup == true,
              from: PinScreenFrom.auth,
            ));
      }
      loader = false;
      update(['login']);
    }
  }

  Future<bool> loginApi() async {
    loader = true;
    update(['login']);

    final response = await LoginApiRepository.loginApiFunction(
        email: emailController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        phoneNoCC: "+${country.phoneCode}",
        type: emailController.text.isEmpty ? "phoneNo" : "email");

    loader = false;
    update(['login']);

    if (response?.isSuccess == true) {
      showCustomToast(response?.message ?? "");
      return true;
    } else {
      return false;
    }
  }

  Future<void> onAuthUsingBioMetricTap() async {
    if (await BiometricService.isBiometricAdded()) {
      skipTabBar = true;
      selectedTab = 0;
      await PrefService.set(PrefKeys.isBiometricEnable, false);
      update(['login']);
    } else {
      openBiometricDialog();
    }
  }

  void openBiometricDialog() {
    openBiometricWarningDialog(
      onEnableTap: () async {
        Get.back();
        await AppSettings.openAppSettings(type: AppSettingsType.security);
      },
      onCancelTap: () {
        Get.back();
        skipTabBar = false;
        selectedTab = 0;
        update(['login']);
      },
    );
  }
}
