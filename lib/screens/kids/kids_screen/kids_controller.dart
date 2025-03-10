import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:carousel_slider/carousel_controller.dart';

class KidsController extends GetxController {
  int currentDotIndex = 0;

  bool switchValue = false;

  int amtIndex = 0;

  int spendingLimit = 0;

  late String? selectedCurrency = currencyList.first;

  CarouselSliderController carouselController = CarouselSliderController();

  TextEditingController topUpAmt = TextEditingController();

  void onPageChanged({required int index}) {
    currentDotIndex = index;
    update(['kids']);
  }

  void switchChanged({required bool value}) {
    switchValue = value;
    update(['kids']);
  }

  void onCurrencySelect(String? value) {
    selectedCurrency = value;
    update(['kids']);
  }

  final List<String> currencyList = ["\$ USD", "€ EUR", "£ GBP"];

  List carouselImages = [
    {
      "img": AssetRes.kidsCardImage1,
      "bal": "\$450,478,889.09",
      "holderName": "John Wick",
      "exD": "10/30",
    },
    {
      "img": AssetRes.kidsCardImage1,
      "bal": "\$710,671,529.37",
      "holderName": "Michel Jackson",
      "exD": "08/29",
    },
    {
      "img": AssetRes.kidsCardImage1,
      "bal": "\$950,378,689.59",
      "holderName": "Shivaji Maharaj",
      "exD": "03/27",
    }
  ];

  List amt = [
    "\$100",
    "\$200",
    "\$300",
    "\$400",
    "\$500",
  ];

  void amtChange({required int index}) {
    amtIndex = index;
    update(['kids']);
  }

  void setSpendingLimit(int value) {
    spendingLimit = value.toInt();
    topUpAmt.text = value.toInt().toString();
    update(["kids"]);
  }
}
