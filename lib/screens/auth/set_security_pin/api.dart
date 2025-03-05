import 'dart:convert';

import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';

class SetPin {
  static Future<bool> setSecurityPinApiFunction({required String pin}) async {
    try {
      final response =
          await ApiService.putApi(url: EndPoints.pin, body: {"pin": pin});

      Map<String, dynamic> result = jsonDecode(response!.body);

      /// show toast
      showCustomToast(result["message"], error: result["status"] != "SUCCESS");

      return (result["status"] == "SUCCESS");
    } catch (e) {
      debugPrint("error set security api => ${e.toString()}");
    }
    return false;
  }
}
