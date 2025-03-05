import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/screens/auth/model/register_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';

class RegisterApi {
  static Future<AppResponse<RegisterData>?> registerApiFunction({
    required String email,
    required String phoneNumber,
    required String phoneNoCC,
    String? referralCode,
  }) async {
    try {
      Map<String, dynamic> body = {
        "email": email,
        "phoneNo": phoneNumber,
        "phoneNoCC": phoneNoCC,
      };

      if (referralCode != null && referralCode != "") {
        body['referralCode'] = referralCode;
      }
      final response =
          await ApiService.postApi(url: EndPoints.register, body: body);

      if (response.isNotNull) {
        final model = appResponseFromJson<RegisterData>(
          response!.body,
          converter: (json) => RegisterData.fromJson(json),
        );
        await PrefService.set(PrefKeys.accessToken, model.data?.token ?? "");
        await PrefService.set(PrefKeys.userEmail, model.data?.email ?? "");

        return model;
      }
    } catch (e) {
      debugPrint("get error from register api => ${e.toString()}");
    }
    return null;
  }
}
