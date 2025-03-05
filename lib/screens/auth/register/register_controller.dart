import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_arg_model.dart';
import 'package:bps_mobile/screens/auth/otp_verification/otp_verification_screen.dart';
import 'package:bps_mobile/screens/auth/register/api.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController referralNumberController =
      TextEditingController();
  String phoneNumberError = "";
  String emailAddressError = "";
  bool loader = false;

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
    update(["register"]);
  }

  bool validation() {
    /// Email Validation
    if (emailController.text.trim().isEmpty) {
      emailAddressError = "email_error".tr;
    } else if (!GetUtils.isEmail(emailController.text.trim())) {
      emailAddressError = "email_validation".tr;
    } else {
      emailAddressError = "";
    }

    /// Phone number Validation
    if (phoneNumberController.text.trim().isEmpty) {
      phoneNumberError = "phone_number_error".tr;
    } else if (phoneNumberController.text.length <= 7) {
      phoneNumberError = "valid_phone_number_error".tr;
    } else if (phoneNumberController.text.length > 15) {
      phoneNumberError = "valid_phone_number_error".tr;
    } else {
      phoneNumberError = "";
    }

    update(['register']);
    return (emailAddressError.isEmpty && phoneNumberError.isEmpty);
  }

  /// create account onTap
  Future<void> createAccountBtn() async {
    if (validation()) {
      if (await createAccountApi()) {
        Get.to(
          () => OtpVerificationScreen(
            fromLoginScreen: false,
            otpVerificationArgModel: OtpVerificationArgModel(
              email: emailController.text.trim(),
              phoneNumber: phoneNumberController.text.trim(),
            ),
          ),
        );
      }
    }
  }

  /// create account api
  Future<bool> createAccountApi() async {
    loader = true;
    update(["register"]);

    final response = await RegisterApi.registerApiFunction(
        email: emailController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        phoneNoCC: "+${country.phoneCode}",
        referralCode: referralNumberController.text.trim());

    loader = false;
    update(["register"]);

    if (response?.isSuccess == true) {
      return true;
    } else {
      return false;
    }
  }

  void onLoginTap() {
    Get.offAll(() => const LoginScreen());
  }
}
