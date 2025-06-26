import 'package:bps_mobile/screens/dashboard/profile/profile_screen.dart';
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
}
