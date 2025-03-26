import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';

class AddNewKidApi {
// --------- Add New Kid -------

  static Future<AppResponse<void>?> addNewKidAPIFunction({
    required String fName,
    required String lName,
    required String email,
    required String dob,
  }) async {
    try {
      Map<String, String> body = {
        "firstName": fName,
        "lastName": lName,
        "email": email,
        "dob": dob,
      };

      final response =
          await ApiService.postApi(url: EndPoints.addNewKid, body: body);

      if (response.isNotNull) {
        final model = appResponseFromJson(
          response!.body,
        );

        if (model.isSuccess) {
          showCustomToast(model.message ?? "SUCCESS");
        } else {
          showCustomToast(model.message ?? "Error", error: true);
        }

        return model;
      }
    } catch (e) {
      debugPrint("add-edit favourite api => ${e.toString()}");
    }
    return null;
  }

// --------- Update Kid Details -------

  static Future<AppResponse<void>?> updateKidAPIFunction({
    required String id,
    required String fName,
    required String lName,
    required String email,
    required String dob,
  }) async {
    try {
      Map<String, String> body = {
        "firstName": fName,
        "lastName": lName,
        "email": email,
        "dob": dob,
      };

      final response = await ApiService.putApi(
          url: "${EndPoints.updateKid}/$id", body: body);

      if (response.isNotNull) {
        final model = appResponseFromJson(
          response!.body,
        );

        if (model.isSuccess) {
          showCustomToast(model.message ?? "SUCCESS");
        } else {
          showCustomToast(model.message ?? "Error", error: true);
        }

        return model;
      }
    } catch (e) {
      debugPrint("Update Kid favourite api => ${e.toString()}");
    }
    return null;
  }
}
