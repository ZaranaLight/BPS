import 'package:get/get.dart';
import 'package:bps_mobile/screens/receive/api/currency_list_api.dart';
import 'package:bps_mobile/screens/receive/model/currency_list_model.dart';

class ReceiveController extends GetxController {
  bool isCryptoSelected = true;

  RxList<BlockchainCurrencyModel> cryptoList = <BlockchainCurrencyModel>[].obs;

  RxBool isLoading = false.obs;

  @override
  void onInit() {
    fetchCurrencies();
    super.onInit();
  }

  Future<void> fetchCurrencies() async {
    isLoading.value = true;
    final response = await BlockchainApi.getBlockchainCurrencies();
    if (response != null) {
      cryptoList.assignAll(response);
    }
    isLoading.value = false;
  }
}
