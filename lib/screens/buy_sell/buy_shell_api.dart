import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';
import '../../common/model/app_response.dart';
import '../../service/api_service.dart';
import '../../utils/end_point.dart';

class BuyShellApi {
  static Future<AppResponse<void>?> addRemoveFavouriteApiFunction(
      {required String id}) async {
    try {
      Map<String, String> body = {"id": id};

      final response =
          await ApiService.postApi(url: EndPoints.setFavouritePair, body: body);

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

//---------------

  static Future<TradeCoinData?> pairApiFunction({required String id}) async {
    try {
      final response = await ApiService.getApi(
        url: "${EndPoints.pairDetail}/$id",
      );

      if (response != null && response.statusCode == 200) {
        final model = appResponseFromJson<TradeCoinData>(
          response.body,
          converter: (json) => TradeCoinData.fromJson(json),
        );
        return model.data;
      }
    } catch (e) {
      debugPrint("pair api => ${e.toString()}");
    }
    return null;
  }
}
