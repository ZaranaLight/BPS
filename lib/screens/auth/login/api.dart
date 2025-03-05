import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/screens/auth/model/login_model.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';

class LoginApiRepository {
  static Future<AppResponse<LoginData>?> loginApiFunction(
      {required String email,
      required String phoneNumber,
      required String phoneNoCC,
      required String type}) async {
    try {
      Map<String, dynamic> body = {};
      if (email == "") {
        body = {
          "phoneNo": phoneNumber,
          "phoneNoCC": phoneNoCC,
          "typeOfLogin": type,
        };
      } else {
        body = {"email": email, "typeOfLogin": type};
      }

      final response =
          await ApiService.postApi(url: EndPoints.login, body: body);

      if (response.isNotNull) {
        final model = appResponseFromJson(
          response!.body,
          converter: (json) => LoginData.fromJson(json),
        );
        await PrefService.set(
            PrefKeys.accessToken, model.data?.token ?? "");
        return model;
      }
    } catch (e) {
      debugPrint("error login api => ${e.toString()}");
    }
    return null;
  }

  static Future<OtpVerificationModel?> loginBiometricApi(
      {required String encryptedString}) async {
    try {
      final response = await ApiService.postApi(
        url: EndPoints.loginBiometric,
        body: {"data": encryptedString},
        skipNavigation: true,
      );

      if (response.isNotNull) {
        final model = otpVerificationModelFromJson(response!.body);
        return model;
      }
      return null;
    } catch (e) {
      debugPrint("forgot Pin Api => ${e.toString()}");
    }
    return null;
  }
}
