import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';

class TradeApi {
  static Future<TradeCoinModel?> getCoinList({
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.currencyPairList,
        queryParams: {
          "maxPrice": 0.23,
          "currencySlug": "TRX",
          "page": page,
          "pageSize": pageSize,
        },
      );

      if (response != null && response.statusCode == 200) {
        final model = appResponseFromJson(
          response.body,
          converter: (json) => TradeCoinModel.fromJson(json),
        );
        if (model.isSuccess) {
          return model.data;
        }
      }

      return null;
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

  static Future<TradeCoinModel?> getFavCoinList({
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.favouritePair,
        queryParams: {
          "currencyType": "CRYPTO",
          "page": page,
          "pageSize": pageSize,
        },
      );

      if (response != null && response.statusCode == 200) {
        final model = appResponseFromJson(
          response.body,
          converter: (json) => TradeCoinModel.fromJson(json),
        );
        if (model.isSuccess) {
          return model.data;
        }
      }

      return null;
    } catch (e, stack) {
      showCatchToast(e.toString(), e, stack);
    }
    return null;
  }

}
