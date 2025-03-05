import 'dart:async';

import 'package:bps_mobile/screens/auth/enter_security_pin/enter_security_pin_screen.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_arg_model.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_model.dart';
import 'package:bps_mobile/screens/auth/otp_verification/api.dart';
import 'package:bps_mobile/screens/auth/set_security_pin/set_security_pin_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpVerificationController extends GetxController {
  TextEditingController otpController = TextEditingController();
  Duration timerDuration = const Duration(seconds: 60);
  Timer? otpTimer;
  bool loader = false;
  bool isEmailScreen = true;
  OtpVerificationArgModel? otpVerificationArgModel;
  bool fromLoginScreen = false;
  String otpError = "";

  void checkIsEmailScreen(bool fromLogin, {OtpVerificationArgModel? model}) {
    fromLoginScreen = fromLogin;
    otpVerificationArgModel = model;
    update(["otp_verification"]);
  }

  @override
  void onInit() {
    startTimer();
    super.onInit();
  }

  void startTimer() {
    otpTimer?.cancel();
    timerDuration = 60.seconds;
    update(['otp_timer']);
    otpTimer = Timer.periodic(1.seconds, (timer) {
      if (timerDuration.inSeconds == 0) {
        otpTimer?.cancel();
        timer.cancel();
      } else {
        timerDuration = Duration(seconds: timerDuration.inSeconds - 1);
      }
      update(['otp_timer']);
    });
  }

  void editEmailOnTap() {
    Get.back();
  }

  bool validation() {
    /// email & pwd
    if (otpController.text.trim().isEmpty) {
      otpError = "please_enter_otp".tr;
    } else if (otpController.text.length < 6) {
      otpError = "please_enter_6_digit".tr;
    } else {
      otpError = "";
    }
    update(["otp_verification"]);
    return otpError.isEmpty;
  }

  Future<void> verifyBtn({VoidCallback? onSuccess}) async {
    if (validation()) {
      if (isEmailScreen == true && fromLoginScreen == false) {
        if (await verifyApiFunction()) {
          isEmailScreen = false;
          otpController.clear();
          if (onSuccess != null) {
            onSuccess();
          }
          update(["otp_verification"]);
        }
      } else if (fromLoginScreen == true) {
        if (await otpVerifyFunction()) {
          Get.to(() => EnterSecurityPinScreen(
                isBiometric:
                    otpVerificationModel?.data?.isBiometricSetup ?? false,
                from: PinScreenFrom.auth,
              ));
        }
      } else {
        if (await verifyApiFunction()) {
          Get.offAll(() => const SetSecurityPinScreen());
          // Get.to(() => const SetSecurityPinScreen());
        }
      }
    }
  }

  /// send otp for verification email and phone number
  Future<bool> verifyApiFunction() async {
    loader = true;
    update(["otp_verification"]);

    final response = await OTPVerificationApi.verifyOtpApiFunction(
      code: otpController.text.trim(),
      mode: fromLoginScreen
          ? (otpVerificationArgModel?.email != "" ? "email" : "phoneNo")
          : isEmailScreen == true
              ? "email"
              : "phoneNo",
    );

    loader = false;
    update(["otp_verification"]);

    if (response) {
      return true;
    } else {
      return false;
    }
  }

  OtpVerificationModel? otpVerificationModel;

  /// via login send otp for verification
  Future<bool> otpVerifyFunction() async {
    loader = true;
    update(["otp_verification"]);

    final response = await OTPVerificationApi.loginVerifyOtpFunction(
        phoneNoCC: otpVerificationArgModel?.phoneNoCC ?? "+91",
        code: otpController.text.trim(),
        type: otpVerificationArgModel?.typeOfLogin ?? "",
        email: otpVerificationArgModel?.email ?? "",
        phoneNumber: otpVerificationArgModel?.phoneNumber ?? "");

    loader = false;
    update(["otp_verification"]);

    if (response?.status == "SUCCESS") {
      otpVerificationModel = response;
      return true;
    } else {
      return false;
    }
  }

  /// resend otp for verification email and phone number

  void resendApiFunction() async {
    loader = true;
    update(["otp_verification"]);
    final response = await OTPVerificationApi.resendOtpApiFunction(
        type: fromLoginScreen == true ? "LOGIN" : "REGISTER",
        mode: isEmailScreen == true ? "email" : "phoneNo");

    loader = false;
    update(["otp_verification"]);

    if (response) {
      /// timer reset
      startTimer();
    }
  }
}
