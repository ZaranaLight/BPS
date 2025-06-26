import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/screens/asset_screen/assets_api.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_screen.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  bool loader = false;
  late String? selectedCurrency = currencyList.first;

  // final List<String> currencyList = ["\$ USD", "€ EUR", "£ GBP"];
  final List<String> currencyList = ["\$ USD"];

  void onCurrencySelect(String? value) {
    selectedCurrency = value;
    update(['home_screen']);
  }

  Future<void> onProfileTap() async {
    await Get.to(() => const ProfileScreen());
    update(['home_screen']);
  }

  @override
  void onInit() {
    init();
    super.onInit();
  }

  void init() {
    getTotalWalletBalance();
  }

  Future<void> getUserDetailAPI({bool? isRefresh}) async {
    final response = await SmartWalletApi.getUserDetailAPI();
    if (response.isNotNull) {
      GlobalData.walletUserID = response?.vaultUserId ?? "";
    }
  }

  void getTotalWalletBalance() async {
    loader = true;
    update(['home_screen']);
    if (GlobalData.totalWalletBalance.isEmpty) {
      await getUserDetailAPI();
    }
    final response =
        await SmartWalletApi.getSmartWalletAPI(id: GlobalData.walletUserID);
    if (response.isNotNull) {
      GlobalData.totalWalletBalance = '${response?.total ?? ""}';
    }
    print('Total Wallet Balance: ${GlobalData.totalWalletBalance}');
    loader = false;
    update(['home_screen']);
  }
}
