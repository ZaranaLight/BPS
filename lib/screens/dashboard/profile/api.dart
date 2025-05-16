import 'dart:convert';
import 'dart:io';
import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/common/model/file_data_model.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/model/edit_profile_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';

import '../../../service/pref_service.dart';
import '../../../utils/pref_keys.dart';
import '../../auth/model/login_with_pin_model.dart';

class ProfileApi {
  static Future<String?> sumSubTokenApi() async {
    try {
      final response = await ApiService.postApi(url: EndPoints.vaultKyc);

      Map<String, dynamic> result = jsonDecode(response!.body);
      String token = "";

      if (result["status"] == "SUCCESS") {
        debugPrint('sumSubToken => ${result["data"]["sumSubToken"]}');
        token = result["data"]["token"];
      }

      return token;
    } catch (e) {
      debugPrint("sumSubToken Api => ${e.toString()}");
    }
    return null;
  }

  static Future<bool?> checkKycDoc() async {
    try {
      final response = await ApiService.getApi(url: EndPoints.vaultKyc);

      if (response != null && response.statusCode == 200) {
        final model = appResponseFromJson<UserModel>(
          response.body,
          converter: (json) => UserModel.fromJson(json),
        );

        if(response.isNotNull && (model.data?.isKycVerified == true)){
          await PrefService.set(PrefKeys.userData, jsonEncode(model.data?.toJson()));
        }
        return model.isSuccess;
      }
    } catch (e) {
      debugPrint("sumSubToken get Api => ${e.toString()}");
    }
    return null;
  }

  static Future<EditProfileModel?> updateUserProfile({
    String? fName,
    String? lName,
    File? profilePicture,
  }) async {
    try {
      final response = await ApiService.uploadFileWithDataApi(
        url: EndPoints.userProfile,
        body: {
          "firstName": fName,
          "lastName": lName,
        },
        fileData: [
          if (profilePicture != null)
            FileDataModel(
              filePath: profilePicture.path,
              keyName: "files",
            ),
        ],
      );

      if (response?.statusCode == 200) {
        final model = appResponseFromJson(
          response?.body ?? "",
          converter: (json) => EditProfileModel.fromJson(json),
        );
        if (model.isSuccess == true) {
          showSuccessToast(model.message ?? "");
          return model.data;
        } else {
          showErrorMsg(model.message ?? "");
        }
      }
      return null;
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    return null;
  }

  static Future<bool> deleteAccount() async {
    try {
      final response = await ApiService.deleteApi(
        url: EndPoints.deleteAccount,
        body: {
          "id": userData?.id?.toString(),
        },
      );

      if (response?.statusCode == 200) {
        final model = appResponseFromJson(
          response?.body ?? "",
        );
        if (model.isSuccess == true) {
          showSuccessToast(model.message ?? "");
          return true;
        } else {
          showErrorMsg(model.message ?? "");
        }
      }
      return false;
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    return false;
  }
}
