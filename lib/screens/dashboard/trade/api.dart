import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';

class TradeApi {
  static Future<TradeCoinModel?> getCoinList({
    int page = 1,
    int pageSize = 100,
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.currencyPairList,
        queryParams: {
          // "currencyType": "CRYPTO",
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
    int pageSize = 50,
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.getFavouritePairs,
        queryParams: {
          // "currencyType": "CRYPTO",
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

  static Future<TradeCoinModel?> getSearchCoinList({
    int page = 1,
    int pageSize = 100,
    required String search,
    int maxPrice = 100,
    String currencySlug = '',
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.currencyPairList,
        queryParams: {
          "page": page,
          "pageSize": pageSize,
          "search": search,
          "maxPrice": maxPrice,
          "currencySlug": currencySlug,
          // "currencyType": "CRYPTO",
        },
      );
      print("?? ALLLLL ??? ${response!.body}");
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

  static Future<TradeCoinModel?> getSearchFavCoinList({
    int page = 1,
    int pageSize = 100,
    required String search,
    int maxPrice = 100,
    String currencySlug = '',
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.getFavouritePairs,
        queryParams: {
          "page": page,
          "pageSize": pageSize,
          "search": search,
          "maxPrice": maxPrice,
          "currencySlug": currencySlug,
          // "currencyType": "CRYPTO",
        },
      );

      print("?? FAVVVVV ??? ${response!.body}");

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
