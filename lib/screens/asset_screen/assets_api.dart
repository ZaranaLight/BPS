import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/screens/asset_screen/model/smart_wallet_model.dart';
import 'package:bps_mobile/screens/asset_screen/model/user_detail_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';

class SmartWalletApi {
  static Future<UserDetailModel?> getUserDetailAPI(
       ) async {
    try {
      final response = await ApiService.getApi(
          url: EndPoints.userDetailAPI);
      final model = appResponseFromJson<UserDetailModel>(
        response!.body,
        converter: (json) => UserDetailModel.fromJson(json),
      );
      return model.data;
    } catch (e) {
      debugPrint("error get chat support ticket api => ${e.toString()}");
    }
    return null;
  }

  static Future<SmartWalletModel?> getSmartWalletAPI(
      {required String id}) async {
    try {
      final response = await ApiService.getApi(
          url: "${EndPoints.smartWalletBalanceApi}/$id");
      final model = appResponseFromJson<SmartWalletModel>(
        response!.body,
        converter: (json) => SmartWalletModel.fromJson(json),
      );
      return model.data;
    } catch (e) {
      debugPrint("error get chat support ticket api => ${e.toString()}");
    }
    return null;
  }
}
