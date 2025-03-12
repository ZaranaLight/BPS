import 'dart:convert';
import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';

class OTPVerificationApi {
  static Future<bool> verifyOtpApiFunction(
      {required String code, required String mode}) async {
    try {
      Map<String, dynamic> body = {
        "code": code,
        "mode": mode,
      };

      final response =
          await ApiService.putApi(url: EndPoints.verify, body: body);

      Map<String, dynamic> result = jsonDecode(response!.body);
      if (result["data"] != null && result["data"].isNotEmpty) {
        await PrefService.set(
            PrefKeys.accessToken, result["data"]["token"] ?? "");
      }

      /// show toast
      showCustomToast(result["message"], error: result["status"] != "SUCCESS");

      return (result["status"] == "SUCCESS");
    } catch (e) {
      debugPrint("error verify api => ${e.toString()}");
    }
    return false;
  }

  static Future<OtpVerificationModel?> loginVerifyOtpFunction(
      {required String code,
      required String type,
      required String email,
      required String phoneNoCC,
      required String phoneNumber}) async {
    try {
      OtpVerificationModel? otpVerificationModel;
      Map<String, dynamic> body = {};

      if (type == "email") {
        body = {"email": email, "typeOfLogin": type, "code": code};
      } else {
        body = {
          "typeOfLogin": type,
          "phoneNo": phoneNumber,
          "phoneNoCC": phoneNoCC,
          "code": code
        };
      }

      final response =
          await ApiService.postApi(url: EndPoints.loginOtp, body: body);

      if (response.isNotNull) {
        otpVerificationModel = otpVerificationModelFromJson(response!.body);
        await PrefService.set(
            PrefKeys.accessToken, otpVerificationModel.data?.token);
        await PrefService.set(
            PrefKeys.userEmail, otpVerificationModel.data?.email);
      }

      /// show toast
      showCustomToast(otpVerificationModel?.message ?? "",
          error: otpVerificationModel?.status != "SUCCESS");

      return otpVerificationModel;
    } catch (e) {
      debugPrint("error from login verify api  => ${e.toString()}");
    }
    return null;
  }

  static Future<bool> resendOtpApiFunction(
      {required String type, required String mode}) async {
    try {
      Map<String, dynamic> body = {
        "type": type,
        "mode": mode,
      };

      final response =
          await ApiService.putApi(url: EndPoints.resend, body: body);

      Map<String, dynamic> result = jsonDecode(response!.body);

      /// show toast
      showCustomToast(result["message"], error: result["status"] != "SUCCESS");

      return (result["status"] == "SUCCESS");
    } catch (e) {
      debugPrint("error on resend api => ${e.toString()}");
    }
    return false;
  }
}
