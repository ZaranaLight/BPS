import 'package:get/get.dart';

class HomeController extends GetxController {
  bool loader = false;
  late String? selectedCurrency = currencyList.first;
  final List<String> currencyList = ["\$ USD", "€ EUR", "£ GBP"];

  void onCurrencySelect(String? value) {
    selectedCurrency = value;
    update(['home_screen']);
  }
}
