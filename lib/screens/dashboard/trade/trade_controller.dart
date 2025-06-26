import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_page.dart';
import 'package:bps_mobile/screens/dashboard/trade/api.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TradeController extends GetxController
    with GetSingleTickerProviderStateMixin {

   TextEditingController searchController = TextEditingController();
  late TabController tabController;
  List<Crypto> tradeList = [
    Crypto(
        name: "Solana",
        pair: "SOL/USDT",
        price: 7.055,
        change: -6.71,
        volume: 3.45),
    Crypto(
        name: "Bitcoin",
        pair: "BTC/USDT",
        price: 38148.37,
        change: -7.44,
        volume: 745.98),
    Crypto(
        name: "Ethereum",
        pair: "ETH/USDT",
        price: 0.5241,
        change: 7.25,
        volume: 1.64),
    Crypto(
        name: "Stellar",
        pair: "XLM/USDT",
        price: 0.3856,
        change: 5.24,
        volume: 2.15),
    Crypto(
        name: "Binance Coin",
        pair: "BNB/USDT",
        price: 9.254,
        change: -2.29,
        volume: 3.48),
    Crypto(
        name: "Litecoin",
        pair: "LTC/USDT",
        price: 4.610,
        change: -5.85,
        volume: 789.36),
    Crypto(
        name: "Solana",
        pair: "SOL/USDT",
        price: 7.055,
        change: -6.71,
        volume: 3.45),
    Crypto(
        name: "Bitcoin",
        pair: "BTC/USDT",
        price: 38148.37,
        change: -7.44,
        volume: 745.98),
    Crypto(
        name: "Ethereum",
        pair: "ETH/USDT",
        price: 0.5241,
        change: 7.25,
        volume: 1.64),
    Crypto(
        name: "Stellar",
        pair: "XLM/USDT",
        price: 0.3856,
        change: 5.24,
        volume: 2.15),
    Crypto(
        name: "Binance Coin",
        pair: "BNB/USDT",
        price: 9.254,
        change: -2.29,
        volume: 3.48),
    Crypto(
        name: "Litecoin",
        pair: "LTC/USDT",
        price: 4.610,
        change: -5.85,
        volume: 789.36),
  ];
  TradeCoinModel? tradeCoinModel;
  TradeCoinModel? favoritesModel;
  TradeCoinModel? searchCoinModel;
  bool loader = false;
  bool tradeApiCalling = false;

  bool favoriteApiCalling = false;
  int currentTabIndex = 0;

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this)
      ..addListener(() {
        if (currentTabIndex != tabController.index) {
          currentTabIndex = tabController.index;

          if (currentTabIndex == 0) {
            getCoinList(resetData: true);
          } else if (currentTabIndex == 1) {
            getFavCoinList(resetData: true);
          }

          update(["trade_controller"]); // ✅ Trigger rebuild
        }
      });

    init();
    super.onInit();
  }

  Future<void> init() async {
    await Future.wait([
      getCoinList(showLoader: true, resetData: true),
      getFavCoinList(showLoader: true, resetData: true),
    ]);
  }

  void clearController()  {
    searchController.clear();
    update(["trade_controller"]);
  }
  Future<void> getCoinList({
    bool showLoader = false,
    bool resetData = false,
  }) async {
    try {
      if (tradeApiCalling) return;
      tradeApiCalling = true;
      if (showLoader) {
        loader = true;
        update(["trade_controller"]);
      }
      final int currentPage = tradeCoinModel?.page ?? 1;
      final model = await TradeApi.getCoinList(
        page: resetData ? 1 : currentPage + 1,
      );
      if (model != null) {
        if (resetData || tradeCoinModel == null) {
          tradeCoinModel = model.copyWith();
        } else {
          final List<TradeCoinData> oldDataList =
              List.from(tradeCoinModel?.data ?? []);
          tradeCoinModel = model.copyWith(
            data: List.from(oldDataList + (model.data ?? [])),
          );
        }
      }
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    loader = false;
    tradeApiCalling = false;
    update(["trade_controller"]);
  }

  Future<void> getFavCoinList({
    bool showLoader = false,
    bool resetData = false,
  }) async {
    try {
      if (favoriteApiCalling) return;
      favoriteApiCalling = true;
      if (showLoader) {
        loader = true;
        update(["trade_controller"]);
      }
      final int currentPage = favoritesModel?.page ?? 1;
      final model = await TradeApi.getFavCoinList(
        page: resetData ? 1 : currentPage + 1,
      );
      if (model != null) {
        if (resetData || favoritesModel == null) {
          favoritesModel = model.copyWith();
        } else {
          final List<TradeCoinData> oldDataList =
              List.from(favoritesModel?.data ?? []);
          favoritesModel = model.copyWith(
            data: List.from(oldDataList + (model.data ?? [])),
          );
        }
      }
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    loader = false;
    favoriteApiCalling = false;
    update(["trade_controller"]);
  }

  Future<void> getSearchCoinList({
    bool showLoader = false,
    bool resetData = false,
    required String search,
  }) async {
    try {
      if (favoriteApiCalling) return;
      favoriteApiCalling = true;
      if (showLoader) {
        loader = true;
        update(["trade_controller"]);
      }
      final int currentPage = searchCoinModel?.page ?? 1;
      TradeCoinModel? model;

      if (tabController.index == 0) {
        model = await TradeApi.getSearchCoinList(
          page: resetData ? 1 : currentPage + 1,
          search: search,
        );
      } else {
        model = await TradeApi.getSearchFavCoinList(
          page: resetData ? 1 : currentPage + 1,
          search: search,
        );
      }

      if (model != null) {
        if (resetData || searchCoinModel == null) {
          searchCoinModel = model.copyWith();
        } else {
          final List<TradeCoinData> oldDataList =
              List.from(searchCoinModel?.data ?? []);
          searchCoinModel = model.copyWith(
            data: List.from(oldDataList + (model.data ?? [])),
          );
        }
      }
    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    loader = false;
    favoriteApiCalling = false;
    update(["trade_controller"]);
  }

  Future<void> onItemTap(TradeCoinData? tradeCoinData) async {
    GlobalData.favoriteCoinValue = false;
    await Get.to(
      () => const BuySellPage(),
      arguments: tradeCoinData,
    );
    if (GlobalData.favoriteCoinValue) {
      getFavCoinList(resetData: true);
    }
  }
}

// Dart model class for representing a cryptocurrency
class Crypto {
  final String name; // Name of the cryptocurrency
  final String pair; // Trading pair, e.g., SOL/USDT
  final double price; // Current price
  final double change; // Percentage change
  final double volume; // Trading volume

  Crypto({
    required this.name,
    required this.pair,
    required this.price,
    required this.change,
    required this.volume,
  });

  // Factory method to create a Crypto instance from a JSON object
  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      name: json['name'],
      pair: json['pair'],
      price: json['price'],
      change: json['change'],
      volume: json['volume'],
    );
  }

  // Convert a Crypto instance into a JSON object
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'pair': pair,
      'price': price,
      'change': change,
      'volume': volume,
    };
  }
}
