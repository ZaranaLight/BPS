import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/screens/buy_sell/model/quick_buy_model.dart';
import 'package:bps_mobile/screens/buy_sell/model/trade_history_model.dart';

class QuickBuyAPI {
  static Future<QuickBuyModel?> quickBuyAPI({
    required String fromAccount,
    required String fromCurrency,
    required String toCurrency,
    required String fromAmount,
  }) async {
    final response = await ApiService.postApi(
      url: EndPoints.quickBuy,
      body: {
        "fromAccount": fromAccount,
        "fromCurrency": fromCurrency,
        "toCurrency": toCurrency,
        "fromAmount": fromAmount,
      },
    );

    if (response != null) {
      final AppResponse<QuickBuyModel> model = appResponseFromJson(
        response.body,
        converter: (json) => QuickBuyModel.fromJson(json),
      );
      return model.isSuccess ? model.data : null;
    } else {
      throw Exception('Failed to load QuickBuy API');
    }
  }
}
