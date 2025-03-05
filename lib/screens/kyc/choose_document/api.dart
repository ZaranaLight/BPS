import 'dart:convert';
import 'dart:io';

import 'package:bps_mobile/common/model/file_data_model.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';

class ChooseDocApi {
  static Future<bool> uploadDocuments(
      {required String docType, required File file}) async {
    try {
      final body = {"docType": docType};

      final response = await ApiService.uploadFileWithDataApi(
        url: EndPoints.kyc,
        body: body,
        fileData: [
          FileDataModel(filePath: file.path, keyName: "files"),
        ],
      );


      Map<String, dynamic> result = jsonDecode(response!.body);

      /// show toast
      showCustomToast(result["message"],error: result["status"] != "SUCCESS");
      if(result["data"] != null && result["data"]["token"] != ""){
        PrefService.set(PrefKeys.kycStatus, "PENDING");
      }

      return (result["status"] == "SUCCESS");
    } catch (e) {
      debugPrint("error upload kyc doc api => ${e.toString()}");
    }
    return false;
  }
}
