import 'package:flutter/cupertino.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/common/model/app_response2.dart';
import 'package:bps_mobile/screens/receive/model/currency_list_model.dart';

class BlockchainApi {
  static Future<List<BlockchainCurrencyModel>?>
      getBlockchainCurrencies() async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.blockchainCurrency,
      );

      if (response != null) {
        final model = appResponse2FromJson<List<BlockchainCurrencyModel>>(
          response.body,
          converter: (jsonList) =>
              jsonList.map((e) => BlockchainCurrencyModel.fromJson(e)).toList(),
        );

        if (model.isSuccess) {
          return model.data;
        }
      }
    } catch (e) {
      debugPrint("Error fetching blockchain currencies: $e");
    }
    return null;
  }
}
