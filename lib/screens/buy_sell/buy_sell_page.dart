import 'dart:math';

import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart' show StackedLoader;
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

class BuySellPage extends StatelessWidget {
  const BuySellPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(BuySellController());
    return Scaffold(
      body: GetBuilder<BuySellController>(
        id: "buy_sell",
        init: BuySellController(),
        builder: (controller) {
          return SafeArea(
            bottom: false,
            child: StackedLoader(
              loading: controller.loader,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            const AppLogoWidget(),
                            const Spacer(),
                            TextButton(
                                onPressed: () {
                                  Get.back();
                                },
                                child: Text(
                                  "back".tr,
                                  style: styleW500S14.copyWith(
                                      color: ColorRes.grey11),
                                ))
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView(
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          children: [
                            Row(
                              children: [
                                SvgNetwork(
                                  url: controller.coinData?.baseCurrencyIconUrl,
                                  height: 25,
                                ),
                                SizedBox(
                                  width: 8.ww,
                                ),
                                Text(
                                  controller.coinData?.getPairSlugFormat ?? "",
                                  style: styleW600S16.copyWith(
                                      color: ColorRes.darkBlue3),
                                ),
                                const Spacer(),
                                controller.favLoader
                                    ? const SizedBox(
                                        height: 15,
                                        width: 15,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1,
                                        ),
                                      )
                                    : InkWell(
                                        onTap: () {
                                          controller.addRemoveFavoriteBtn(
                                              id: (controller.coinData?.id ?? 0)
                                                  .toString());
                                        },
                                        child: SvgAsset(
                                          imagePath:
                                              controller.coinData?.isFav == true
                                                  ? AssetRes.favouriteIcon
                                                  : AssetRes
                                                      .favouriteOutlineIcon,
                                        ),
                                      ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      (controller.coinData?.price ?? 0)
                                          .toString(),
                                      style:
                                          styleW600S24.copyWith(fontSize: 32),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const SvgAsset(
                                            imagePath: AssetRes.chartIcon),
                                        Text(
                                          "\$1,321.41(27.05%)",
                                          style: styleW400S14.copyWith(
                                            color: ColorRes.green6,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 128.ww,
                                  child: Column(
                                    children: [
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "24h Vol",
                                              style: styleW400S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                            Text(
                                              "\$1,928,868,652",
                                              style: styleW600S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                          ]),
                                      const SizedBox(height: 4),
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "24h Vol",
                                              style: styleW400S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                            Text(
                                              "\$1,928,868,652",
                                              style: styleW600S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                          ]),
                                      const SizedBox(height: 4),
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "24h Vol",
                                              style: styleW400S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                            Text(
                                              "\$1,928,868,652",
                                              style: styleW600S10.copyWith(
                                                color: ColorRes.grey9,
                                              ),
                                            ),
                                          ]),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 400,
                              width: MediaQuery.of(context).size.width,
                              child: InAppWebView(
                                initialData: InAppWebViewInitialData(
                                    data: controller.chartScript),
                              ),
                            ),

                            /* const Divider(),
                            Builder(builder: (context) {
                              Map<String, double> data = {
                                'Today': 0.25,
                                '7d': 8.83,
                                '30d': 70.64,
                                '90d': 202.29,
                                '180d': 182.09,
                                '1y': 344.51,
                              };

                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: List.generate(
                                  data.length,
                                  (index) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(data.keys.toList()[index],
                                            style: styleW400S10.copyWith(
                                              color: ColorRes.grey3,
                                            )),
                                        Text(
                                          "${data.values.toList()[index]}%",
                                          style: styleW400S10.copyWith(
                                            color: ColorRes.green3,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              );
                            }),
                            const SizedBox(height: 15),
                            Container(
                              height: 48.hh,
                              decoration: BoxDecoration(
                                color: ColorRes.buttonColor.withValues(alpha:0.23),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(
                                        0x26FFFFFF), // The hexadecimal value #FFFFFF26
                                    offset: Offset(0, 1.61), // X and Y offset
                                    blurRadius: 5.65, // Blur radius
                                    spreadRadius: 0, // Spread radius
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: List.generate(
                                  controller.timeFilters.length,
                                  (index) {
                                    bool isSelected =
                                        controller.timeFilters[index] ==
                                            controller.selectedTimeFilter;
                                    return InkWell(
                                      onTap: () {
                                        controller.selectedTimeFilter =
                                            controller.timeFilters[index];
                                        controller
                                            .update(["buy_sell_controller"]);
                                      },
                                      child: Container(
                                        width: 55,
                                        height: 33,
                                        decoration: isSelected
                                            ? BoxDecoration(
                                                color: ColorRes.buttonColor,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              )
                                            : null,
                                        child: Center(
                                          child: Text(
                                            controller.timeFilters[index],
                                            style: styleW500S13.copyWith(
                                              color: isSelected
                                                  ? ColorRes.white
                                                  : ColorRes.black2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),*/
                            SizedBox(
                              height: 16.hh,
                            ),
                            Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: ColorRes.white,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Row(
                                children: List.generate(
                                  TabEnum.values.length,
                                  (index) => Expanded(
                                    child: InkWell(
                                      onTap: () {
                                        controller.selectedTab =
                                            TabEnum.values[index];
                                        controller
                                            .update(["buy_sell_controller"]);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        color: controller.selectedTab ==
                                                TabEnum.values[index]
                                            ? ColorRes.buttonColor
                                                .withValues(alpha: .23)
                                            : Colors.white,
                                        child: Center(
                                          child: Text(
                                            TabEnum.values[index].name.tr,
                                            style: styleW400S11.copyWith(
                                              color: controller.selectedTab ==
                                                      TabEnum.values[index]
                                                  ? ColorRes.buttonColor
                                                  : ColorRes.grey10,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (controller.selectedTab == TabEnum.orderBook)
                              _OrderBookWidget(),
                            if (controller.selectedTab == TabEnum.openOrder)
                              TradeDataTable(),
                            if (controller.selectedTab == TabEnum.tradeHistory)
                              _TradeHistoryWidget(),
                            SizedBox(
                              height: 88.hh,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 18, horizontal: 21),
                    height: 88.hh,
                    width: 100.w,
                    decoration: const BoxDecoration(
                      color: ColorRes.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(
                              0x24000000), // The hexadecimal value #00000024
                          offset: Offset(0, -9), // X and Y offset
                          blurRadius: 47.1, // Blur radius
                          spreadRadius: 0, // Spread radius
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CommonAppButton(
                          title: "sell".tr,
                          height: 52.hh,
                          width: 153.ww,
                          padding: EdgeInsets.zero,
                          bgColor: ColorRes.lightBlue2,
                          style: styleW500S14.copyWith(
                              color: ColorRes.buttonColor),
                          onTap: controller.onSellClicked,
                        ),
                        CommonAppButton(
                          title: "buy".tr,
                          height: 52.hh,
                          width: 153.ww,
                          padding: EdgeInsets.zero,
                          bgColor: ColorRes.buttonColor,
                          style:
                              styleW500S14.copyWith(color: ColorRes.lightBlue2),
                          onTap: controller.onBuyClicked,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TradeHistoryWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    "Price (USD)",
                    style: styleW500S12,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    "Amount (BTC)",
                    style: styleW500S12,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Sum (BTC)",
                        style: styleW500S12,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      const SvgAsset(imagePath: AssetRes.tradeIcon)
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.hh,
          ),
          ...List.generate(
            10,
            (index) => TradeTile(
              isItGreen: false,
              num1: (Random().nextDouble() * 100).roundToDouble(),
              num2: 22.55,
              num3: 55.96,
            ),
          ),
          SizedBox(
            height: 20.hh,
          ),
          //$66,455,00
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "\$66,455,00",
                    style: styleW600S24.copyWith(
                        color: ColorRes.green2, fontSize: 29),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "-2.24",
                        style: styleW400S14.copyWith(color: ColorRes.red3),
                      ),
                      Text(
                        "+0.26%",
                        style: styleW400S14.copyWith(color: ColorRes.green2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20.hh,
          ),
          ...List.generate(
            10,
            (index) => TradeTile(
              isItGreen: true,
              num1: (Random().nextDouble() * 100).roundToDouble(),
              num2: 22.55,
              num3: 55.96,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderBookWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BuySellController>(
      id: "buy_sell_controller",
      init: BuySellController(),
      initState: (_) {},
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(12),
          color: ColorRes.grey8,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "bid".tr,
                    style: styleW600S12.copyWith(
                      color: ColorRes.darkBlue3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const OrderTile(
                    isItGreen: true,
                    num1: 74.70,
                    num2: 60.53,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 83.12,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 18.36,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 22.44,
                    num2: 55.05,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 86.45,
                    num2: 52.49,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 84.80,
                    num2: 60.05,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 74.70,
                    num2: 60.53,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 83.12,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 18.36,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 22.44,
                    num2: 55.05,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 86.45,
                    num2: 52.49,
                  ),
                  const OrderTile(
                    isItGreen: true,
                    num1: 84.80,
                    num2: 60.05,
                  ),
                ],
              ),
              SizedBox(
                width: 8.ww,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "ask".tr,
                    style: styleW600S12.copyWith(
                      color: ColorRes.darkBlue3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const OrderTile(
                    isItGreen: false,
                    num1: 74.70,
                    num2: 60.53,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 83.12,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 18.36,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 22.44,
                    num2: 55.05,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 86.45,
                    num2: 52.49,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 84.80,
                    num2: 60.05,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 74.70,
                    num2: 60.53,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 83.12,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 18.36,
                    num2: 60.17,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 22.44,
                    num2: 55.05,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 86.45,
                    num2: 52.49,
                  ),
                  const OrderTile(
                    isItGreen: false,
                    num1: 84.80,
                    num2: 60.05,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class OrderTile extends StatelessWidget {
  const OrderTile({
    super.key,
    required this.num1,
    required this.num2,
    required this.isItGreen,
  });

  final double num1;
  final double num2;
  final bool isItGreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22.hh,
      width: 40.w,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isItGreen ? ColorRes.lightGreen2 : ColorRes.lightRed,
            isItGreen ? ColorRes.lightGreen2 : ColorRes.lightRed,
            Colors.transparent,
            Colors.transparent,
          ],
          stops: [0.0, num1 / 100, num1 / 100, 1],
          begin: isItGreen ? Alignment.centerRight : Alignment.centerLeft,
          end: isItGreen ? Alignment.centerLeft : Alignment.centerRight,
        ),
      ),
      padding: const EdgeInsets.only(right: 8) +
          const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$num1",
            style: styleW400S11.copyWith(
              color: isItGreen ? ColorRes.grey9 : ColorRes.darkRed2,
            ),
          ),
          const Spacer(),
          Text(
            "$num2",
            style: styleW400S11.copyWith(
              color: isItGreen ? ColorRes.darkGreen : ColorRes.grey9,
            ),
          ),
        ],
      ),
    );
  }
}

class TradeTile extends StatelessWidget {
  const TradeTile({
    super.key,
    required this.num1,
    required this.num2,
    required this.num3,
    required this.isItGreen,
  });

  final double num1;
  final double num2;
  final double num3;
  final bool isItGreen;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22.hh,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isItGreen
                ? ColorRes.green2.withValues(alpha: .20)
                : ColorRes.red3.withValues(alpha: .20),
            isItGreen
                ? ColorRes.green2.withValues(alpha: .20)
                : ColorRes.red3.withValues(alpha: .20),
            Colors.transparent,
            Colors.transparent,
          ],
          stops: [0.0, num1 / 100, num1 / 100, 1],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      padding: const EdgeInsets.only(right: 8) +
          const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                "$num1",
                style: styleW400S11.copyWith(
                  color: isItGreen ? ColorRes.green2 : ColorRes.red3,
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "$num2",
                style: styleW400S11.copyWith(
                  color: isItGreen ? ColorRes.green2 : ColorRes.red3,
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                "$num3",
                style: styleW400S11.copyWith(
                  color: ColorRes.grey9,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y);

  final String x;
  final double y;
}

class TradeDataTable extends StatelessWidget {
  // Define a list of map data
  final List<Map<String, String>> tradeData = [
    {
      "Pair": "SOL/USDT",
      "Type": "Limit",
      "Side": "Buy",
      "Price": "25000 USDT",
      "Amount": "0.036 BTC",
      "Filled": "0.00%",
      "Total": "900 USDT",
      "Trigger Condition": "- / -",
      "Date": "21 Apr, 12:34",
    },
    {
      "Pair": "SOL/USDT",
      "Type": "Limit",
      "Side": "Sell",
      "Price": "25000 USDT",
      "Amount": "0.036 BTC",
      "Filled": "0.00%",
      "Total": "900 USDT",
      "Trigger Condition": "- / -",
      "Date": "21 Apr, 12:34",
    },
    {
      "Pair": "SOL/USDT",
      "Type": "Limit",
      "Side": "Buy",
      "Price": "25000 USDT",
      "Amount": "0.036 BTC",
      "Filled": "0.00%",
      "Total": "900 USDT",
      "Trigger Condition": "- / -",
      "Date": "21 Apr, 12:34",
    },
    {
      "Pair": "SOL/USDT",
      "Type": "Limit",
      "Side": "Sell",
      "Price": "\$43,975.72",
      "Amount": "0.036 BTC",
      "Filled": "+0.60%",
      "Total": "\$43,975.72",
      "Trigger Condition": "- / -",
      "Date": "21 Apr, 12:34",
    },
  ];

  TradeDataTable({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: _buildColumns(),
        rows: _buildRows(),
      ),
    );
  }

  // Dynamically generate column headers from the first map's keys
  List<DataColumn> _buildColumns() {
    return tradeData[0].keys.map((key) {
      return DataColumn(
          label: Text(key,
              style: styleW500S12.copyWith(
                color: ColorRes.grey9,
              )));
    }).toList();
  }

  // Dynamically generate rows from the data list
  List<DataRow> _buildRows() {
    return tradeData.map((row) {
      return DataRow(
        cells: row.values.map((value) {
          var style = styleW500S12.copyWith(
            color: ColorRes.black,
          );
          if (value == "Buy") {
            style = styleW500S12.copyWith(
              color: ColorRes.green2,
            );
          }
          if (value == "Sell") {
            style = styleW500S12.copyWith(
              color: ColorRes.red3,
            );
          }
          return DataCell(
            Text(
              value,
              style: style,
            ),
          );
        }).toList(),
      );
    }).toList();
  }
}
