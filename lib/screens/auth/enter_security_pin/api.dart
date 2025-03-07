import 'dart:convert';

import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/auth/model/login_with_pin_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';

class LoginWithPinApi {
  static Future<LoginWithPinModel?> enterSecurityPinApiFunction(
      {required String pin}) async {
    try {
      LoginWithPinModel? loginWithPinModel;
      final response = await ApiService.postApi(url: EndPoints.loginPin, body: {
        "email": PrefService.getString(PrefKeys.userEmail),
        "pin": pin
      });

      if (response.isNotNull) {
        loginWithPinModel = loginWithPinModelFromJson(response!.body);
        await PrefService.set(
            PrefKeys.userData, jsonEncode(loginWithPinModel.data?.toJson()));
        await deleteImageFromCache(loginWithPinModel.data?.profileImage);
        await PrefService.set(
            PrefKeys.accessToken, loginWithPinModel.data?.token ?? "");
        await PrefService.set(PrefKeys.isKYCVerified,
            loginWithPinModel.data?.isKycVerified ?? false);
        await PrefService.set(
            PrefKeys.kycStatus, loginWithPinModel.data?.kycStatus ?? "");
      }
      return loginWithPinModel;
    } catch (e) {
      debugPrint("check security pin from login api => ${e.toString()}");
    }
    return null;
  }

  static Future<bool> forgotPinApi({required String encryptedString}) async {
    try {
      final response = await ApiService.putApi(url: EndPoints.forgotPin, body: {
        "data": encryptedString,
      });

      if (response.isNotNull) {
        Map<String, dynamic> result = jsonDecode(response!.body);
        return result["status"] == "SUCCESS";
      }
      return false;
    } catch (e) {
      debugPrint("forgot Pin Api => ${e.toString()}");
    }
    return false;
  }

  static Future<bool> setBiometricAPI() async {
    try {
      final response = await ApiService.putApi(url: EndPoints.biometric);

      if (response.isNotNull) {
        Map<String, dynamic> result = jsonDecode(response!.body);
        if (result["status"] == "SUCCESS") {
          // await PrefService.set(PrefKeys.isBiometricEnable, true);
          showCustomToast(result["message"] ?? "Success");
          return true;
        } else {
          showCustomToast(result["message"] ?? "Error", error: true);
          return false;
        }
      }
      return false;
    } catch (e) {
      debugPrint("forgot Pin Api => ${e.toString()}");
    }
    return false;
  }
}
