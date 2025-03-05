import 'package:bps_mobile/common/widget/success_dialog.dart';
import 'package:bps_mobile/screens/auth/forgot_pin/api.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/dashboard/dashboard_screen.dart';
import 'package:bps_mobile/screens/support/help_support/api.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bps_mobile/common/extantion.dart';

class ForgotPinController extends GetxController {
  TextEditingController enterPinController = TextEditingController();
  TextEditingController confirmPinController = TextEditingController();
  TextEditingController emailController = TextEditingController(text: PrefService.getString(PrefKeys.userEmail));
  TextEditingController messageController = TextEditingController();

  String setPinError = "";
  String confirmPinError = "";
  String emailAddressError = "";
  String messageError = "";

  bool loader = false;

  bool validation() {
    /// set new pin Validation
    if (enterPinController.text.trim().isEmpty) {
      setPinError = "please_enter_your_pin".tr;
    } else if (enterPinController.text.length < 6) {
      setPinError = "set_your_pin".tr;
    } else {
      setPinError = "";
    }

    /// confirm pin Validation
    if (confirmPinController.text.trim().isEmpty) {
      confirmPinError = "please_enter_your_pin".tr;
    } else if (confirmPinController.text.length < 6) {
      confirmPinError = "set_your_pin".tr;
    } else if (enterPinController.text.trim() !=
        confirmPinController.text.trim()) {
      confirmPinError = "confirm_not_matched".tr;
    } else {
      confirmPinError = "";
    }

    update(['forgot_pin']);
    return (setPinError.isEmpty || confirmPinError.isEmpty);
  }

  void setNewPinCodeBtn() async {
    if (validation()) {
      if (await setNewPinFunction()) {
        Get.back();
        openSuccessDialog(
          content: "pin_code_has_been_reset".tr,
          onSubmitTap: () {
            Get.offAll(() => const DashboardScreen());
          },
          submitText: "all_done".tr,
        );
      }
    }
  }

  Future<bool> setNewPinFunction() async {
    final response = await ForgotPinApi.forgotApiFunction(
        pin: confirmPinController.text.trim());

    return (response?.status == "SUCCESS");
  }

  /// check validation for raise a complain
  bool raiseComplainValidation() {
    if (emailController.text.trim().isEmpty) {
      emailAddressError = "email_error".tr;
    } else if (!GetUtils.isEmail(emailController.text.trim())) {
      emailAddressError = "email_validation".tr;
    } else {
      emailAddressError = "";
    }

    if (messageController.text.trim().isEmpty) {
      messageError = "please_enter_your_message".tr;
    } else {
      messageError = "";
    }

    update(['raise_complain']);
    return (emailAddressError.isEmpty && messageError.isEmpty);
  }

  void sendBtn() async {
    if (raiseComplainValidation()) {
      if (await sendComplainApi()) {
        Get.back();
        emailController.clear();
        messageController.clear();
        openSuccessDialog(
          image: AssetRes.complainSentImg,
          content: "your_complaint_has_been_sent".tr,
          title: "complain_sent".tr,
          onSubmitTap: () {
            Get.back();
            Get.offAll(() => const LoginScreen());
          },
          submitText: "okay".tr,
        );
      }
    }
  }

  Future<bool> sendComplainApi() async {
    loader = true;
    update(['help_support']);

    final response = await HelpSupportApi.createTicketApiFunction(
        message: messageController.text.trim(),status: "HIGH",requestType: "ACCOUNT_ACCESS_ISSUE");

    if (response.isNotNull && response?.status == "SUCCESS") {
      return true;
    } else {
      return false;
    }
  }

  void onSecurityPinChange(String value){
    confirmPinController.clear();
  }
}
