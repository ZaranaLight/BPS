import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/screens/buy_sell/model/trade_history_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';

class TradeHistoryAPI {
 static Future<TradeHistoryModel?> tradeHistoryAPI() async {
    final response = await ApiService.getApi(
      url: EndPoints.tradeHistory,
    );

    if (response != null) {
      final AppResponse<TradeHistoryModel> model = appResponseFromJson(
        response.body,
        converter: (json) => TradeHistoryModel.fromJson(json),
      );
      return model.isSuccess ? model.data : null;
    } else {
      throw Exception('Failed to load trade pairs');
    }
  }
}
