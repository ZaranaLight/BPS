import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AssetController extends GetxController {
  bool isSearching = false;

  TextEditingController searchController = TextEditingController();

  final List<String> currencyList = ["\$ USD", "€ EUR", "£ GBP"];

  void onChangeSearching() {
    isSearching = !isSearching;
    update(['asset']);
  }
}
