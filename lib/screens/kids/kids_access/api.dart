import 'package:bps_mobile/common/model/app_response.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/screens/kids/kids_access/model/kids_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';

class KidsAccessApi {
  static Future<KidsModel?> getKidsList({
    int page = 1,
    int pageSize = 50,
    bool isPendingStatus = false,
  }) async {
    try {
      final response = await ApiService.getApi(
        url: EndPoints.getKidList,
        queryParams: {
          "status": isPendingStatus ? "PENDING" : "ACTIVE",
          "page": page,
          "pageSize": pageSize,
        },
      );

      if (response != null && response.statusCode == 200) {
        final model = appResponseFromJson<KidsModel>(
          response.body,
          converter: (json) => KidsModel.fromJson(json),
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
