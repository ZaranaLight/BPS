import 'dart:convert';

import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';

class ProfileApi {
  static Future<String?> sumSubTokenApi() async {
    try {
      final response = await ApiService.postApi(url: EndPoints.vaultKyc);

      Map<String, dynamic> result = jsonDecode(response!.body);
      String token = "";

      if(result["status"] == "SUCCESS"){
        debugPrint('sumSubToken => ${result["data"]["sumSubToken"]}');
       token = result["data"]["sumSubToken"];
      }

      return token;
    } catch (e) {
      debugPrint("sumSubToken Api => ${e.toString()}");
    }
    return null;
  }

  static Future<void> checkKycDoc()async {
    try {
      final response = await ApiService.getApi(url: EndPoints.vaultKyc);

      Map<String, dynamic> result = jsonDecode(response!.body);

      if(result["status"] == "SUCCESS"){
        debugPrint('sumSubToken => ${result["data"]["sumSubToken"]}');
      }

      return;
    } catch (e) {
      debugPrint("sumSubToken get Api => ${e.toString()}");
    }
    return;
  }
}