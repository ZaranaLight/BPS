import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/screens/asset_screen/assets_api.dart';
import 'package:bps_mobile/screens/asset_screen/model/smart_wallet_model.dart';
import 'package:bps_mobile/screens/asset_screen/model/user_detail_model.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AssetController extends GetxController {
  bool loader = false;
  bool isSearching = false;
  SmartWalletModel? smartWalletModel;
  UserDetailModel? userDetailModel;
  List<Balances> balanceList = [];
  String vaultUserId = "";
  TextEditingController searchController = TextEditingController();

  // final List<String> currencyList = ["\$ USD", "€ EUR", "£ GBP"];
  final List<String> currencyList = [
    "\$ USD",
  ];

  @override
  void onInit() {
    super.onInit();
    getSmartWalletAPI(isRefresh: false);
  }

  void onChangeSearching() {
    isSearching = !isSearching;
    update(['asset']);
  }

  Future<void> getSmartWalletAPI({bool? isRefresh}) async {
    if (isRefresh!) {
      loader = false;
    } else {
      loader = true;
    }
    if (userDetailModel?.vaultUserId == null) {
      await getUserDetailAPI();
    }
    final response = await SmartWalletApi.getSmartWalletAPI(
        id: userDetailModel!.vaultUserId!);
    if (response.isNotNull) {
      smartWalletModel = response;
      balanceList = smartWalletModel?.balances ?? balanceList;
      balanceList = balanceList.reversed.toList();
    }

    loader = false;
    update(['balances']);
  }

  Future<void> getUserDetailAPI({bool? isRefresh}) async {
    final response = await SmartWalletApi.getUserDetailAPI();
    if (response.isNotNull) {
      userDetailModel = response;
      vaultUserId = response?.vaultUserId ?? "";
      GlobalData.walletUserID = vaultUserId;
      PrefService.prefs.setString("account_id", response?.vaultUserId ?? "");
      PrefService.prefs.setString("user_id", response?.userId.toString() ?? "");
    }
  }
}
