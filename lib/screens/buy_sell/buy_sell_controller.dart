import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/asset_screen/model/user_detail_model.dart';
import 'package:bps_mobile/screens/buy_sell/api/quick_buy_api.dart';
import 'package:bps_mobile/screens/buy_sell/api/trade_history_api.dart';
import 'package:bps_mobile/screens/buy_sell/bottomsheet/fee_info_bottomsheet.dart';
import 'package:bps_mobile/screens/buy_sell/bottomsheet/limit_bottomsheet.dart';
import 'package:bps_mobile/screens/buy_sell/bottomsheet/transaction_summary_bottomsheet.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_page.dart';
import 'package:bps_mobile/screens/buy_sell/buy_shell_api.dart';
import 'package:bps_mobile/screens/buy_sell/model/trade_history_model.dart';
import 'package:bps_mobile/screens/buy_sell/success_page.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';

enum BuyType {
  limit('Limit'),
  market('Market'),
  stopLimit('Stop-loss Limit'),
  stopMarket('Stop-loss Market');

  final String value;

  const BuyType(this.value);
}

enum OrderType {
  gtc('GTC'),
  fok('FOK'),
  ioc('IOC');

  final String value;

  const OrderType(this.value);
}

enum TabEnum { orderBook, openOrder, tradeHistory }

class BuySellController extends GetxController {
  bool loader = false;
  BuyType selectedBuyType = BuyType.limit;
  OrderType selectedOrderType = OrderType.gtc;
  TabEnum selectedTab = TabEnum.orderBook;
  bool isBuying = false;
  double price = 59;
  double quantity = 59;

  double orderValue = 0;
  double limit = 59;
  double trigger = 59;
  TradeCoinData? coinData;

  bool favLoader = false;
  bool didAgree = true;
  RxBool isLoading = false.obs;

  final String chartScript = '''<!-- TradingView Widget BEGIN -->
<div class="tradingview-widget-container" style="height:100%;width:100%">
  <div class="tradingview-widget-container__widget" style="height:calc(100% - 32px);width:100%"></div>
  <div class="tradingview-widget-copyright"><a href="https://www.tradingview.com/" rel="noopener nofollow" target="_blank"><span class="blue-text">Track all markets on TradingView</span></a></div>
  <script type="text/javascript" src="https://s3.tradingview.com/external-embedding/embed-widget-advanced-chart.js" async>
  {
  "autosize": true,
  "symbol": "NASDAQ:AAPL",
  "interval": "D",
  "timezone": "Etc/UTC",
  "theme": "white",
  "style": "1",
  "locale": "en",
  "allow_symbol_change": true,
  "calendar": false,
  "support_host": "https://www.tradingview.com"
}
  </script>
</div>
<!-- TradingView Widget END -->''';

  late List<ChartData> data;

  // late TooltipBehavior tooltip;

  List<String> typeFilters = [
    'MA',
    'EMA',
    'BOLL',
    'VOL',
    'MACD',
    'KDJ',
    'RSI',
    'None',
  ];

  List<String> timeFilters = [
    'Live',
    '1D',
    '1W',
    '1M',
    '1Y',
    'All',
  ];

  late String selectedTimeFilter;

  @override
  void onInit() {
    fetchTradeHistory();

    GlobalData.favoriteCoinValue = false;
    selectedTimeFilter = timeFilters[0];

    if (Get.arguments is TradeCoinData) {
      coinData = Get.arguments;
      update(["buy_sell"]);
      getPairDetail();
    }
    data = [
      ChartData('CHN', 12),
      ChartData('GER', 15),
      ChartData('RUS', 30),
      ChartData('BRZ', 6.4),
      ChartData('IND', 14)
    ];
    // tooltip = TooltipBehavior(enable: true);

    super.onInit();
  }

  void openTransactionSummary() {
    if (didAgree != true) {
      return;
    }
    Get.back();
    Get.bottomSheet(const TransactionSummaryBottomsheet(),
        isScrollControlled: true);
  }

  void onAgreeChanged(bool? isAgree) {
    if (isAgree == null) return;
    didAgree = isAgree;
    update(["fee_info_bottomsheet"]);
  }

  void priceIncrement() {
    price += 1;
    orderValue = price * quantity;
    update(["limit_bottomsheet"]);
  }

  void priceDecrement() {
    price -= 1;
    orderValue = price * quantity;
    update(["limit_bottomsheet"]);
  }

  void quantityIncrement() {
    quantity += 1;
    orderValue = price * quantity;
    update(["limit_bottomsheet"]);
  }

  void quantityDecrement() {
    quantity -= 1;
    orderValue = price * quantity;
    update(["limit_bottomsheet"]);
  }

  void limitIncrement() {
    limit += 1;
    update(["limit_bottomsheet"]);
  }

  void limitDecrement() {
    limit -= 1;
    update(["limit_bottomsheet"]);
  }

  void triggerIncrement() {
    trigger += 1;
    update(["limit_bottomsheet"]);
  }

  void triggerDecrement() {
    trigger -= 1;
    update(["limit_bottomsheet"]);
  }

  void onBuyTypeChanged(BuyType? value) {
    if (value != null) {
      selectedBuyType = value;
      update(["limit_bottomsheet"]);
    }
  }

  void onOrderTypeChanged(OrderType? value) {
    if (value != null) {
      selectedOrderType = value;
      update(["limit_bottomsheet"]);
    }
  }

  void onBuyClicked(TradeCoinData? coinData) {
    orderValue = price * quantity;
    if (userData?.role == "KID") {
      showErrorMsg("you_are_not_eligible_to_buy_or_sell".tr);
      return;
    }
    isBuying = true;
    update();
    Get.bottomSheet(
      LimitBottomsheet(
        coinData: coinData,
      ),
      isScrollControlled: true,
    );
  }

  UserDetailModel? userDetailModel;

  void onSellClicked() {
    orderValue = price * quantity;
    if (userData?.role == "KID") {
      showErrorMsg("you_are_not_eligible_to_buy_or_sell".tr);
      return;
    }
    isBuying = false;
    update();
    Get.bottomSheet(
      LimitBottomsheet(),
      isScrollControlled: true,
    );
  }

  void onTransactionSuccess() {
    Get.dialog(const Center(
      child: CircularProgressIndicator(
        backgroundColor: ColorRes.white,
      ),
    ),barrierDismissible: false);
    Future.delayed(
      2.seconds,
      () {
        Get.back(closeOverlays: true);
        showToastWidget(
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 14,
            ),
            decoration: BoxDecoration(
              color: ColorRes.black4,
              borderRadius: BorderRadius.circular(4),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000), // The hexadecimal value #00000040
                  offset: Offset(0, 4), // X and Y offset
                  blurRadius: 10.3, // Blur radius
                  spreadRadius: 0, // Spread radius
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  color: ColorRes.green3,
                  size: 13,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  "Success ${isBuying ? "Buy" : "Sell"}(BTC)",
                  style: styleW400S12.copyWith(color: ColorRes.white2),
                ),
                const Spacer(),
                InkWell(
                  onTap: () {
                    dismissAllToast();
                  },
                  child: Text(
                    "Dismiss",
                    style: styleW400S12.copyWith(color: ColorRes.white),
                  ),
                ),
              ],
            ),
          ),
          position: ToastPosition.bottom,
        );
        Get.to(() => const SuccessPage());
      },
    );
  }
  Future<void> onQuickBuySuccess() async {
    try {
      Get.dialog(
        const Center(
          child: CircularProgressIndicator(
            backgroundColor: ColorRes.white,
          ),
        ),
        barrierDismissible: false,
      );

      final response = await QuickBuyAPI.quickBuyAPI(
        fromAccount: PrefService.prefs.getString("account_id") ?? "",
        fromCurrency: coinData?.baseCurrencySlug ?? "",
        toCurrency: coinData?.quoteCurrencySlug ?? "",
        fromAmount: "$orderValue",
      );

      Get.back(); // Always close the loader

      if (response != null) {
        showSuccessToast( "Transaction successful");
        Get.back();
        Get.back();
        Get.to(() => const SuccessPage());
      } else {
        showErrorMsg("Transaction failed");
      }
    } catch (e) {
      Get.back(); // Ensure dialog closes even on exception
      showErrorMsg("Unexpected error: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  clickedOnQuickButton() {
    if (isBuying == false) {
      openTransactionSummary();
      return;
    }
    Get.back();
    Get.bottomSheet(
      const FeeInfoBottomsheet(),
      isScrollControlled: true,
    );
  }

  void addRemoveFavoriteBtn({required String id}) async {
    favLoader = true;
    update(['buy_sell']);

    final model = await BuyShellApi.addRemoveFavouriteApiFunction(id: id);

    if (model?.isSuccess == true) {
      GlobalData.favoriteCoinValue = true;
      await getPairDetail();
    }

    favLoader = false;
    update(['buy_sell']);
  }

  Future<void> getPairDetail() async {
    loader = true;
    update(['buy_sell']);

    coinData = await BuyShellApi.pairApiFunction(
      id: coinData?.id?.toString() ?? "0",
    );

    GlobalData.favoriteCoinValue = true;
    loader = false;
    update(['buy_sell']);
  }

//======================== Trade History API ===================================
  RxList<Withdraw> tradeHistoryList = <Withdraw>[].obs;
  Future<void> fetchTradeHistory() async {
    isLoading.value = true;
    final response = await TradeHistoryAPI.tradeHistoryAPI();

    if (response != null) {
      tradeHistoryList.assignAll(response.withdraw?.toList() ?? []);
    }
    isLoading.value = false;
  }
//==============================================================================
}
