import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_page.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CryptoItem extends StatelessWidget {
  final TradeCoinData? coinData;
  final bool fromSearch;

  const CryptoItem({
    super.key,
    required this.coinData,
    this.fromSearch = false,
  });

  @override
  Widget build(BuildContext context) {
    const isPositive = true;
    final TradeController controller = Get.find<TradeController>();

    return InkWell(
      onTap: () {
        // if (fromSearch == true) {
        //   Get.back();
        // }
        controller.onItemTap(coinData);
      },
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: SvgNetwork(
                url: coinData?.baseCurrencyIconUrl,
                height: 25,
              ),
            ),
            SizedBox(
              width: 10.ww,
            ),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coinData?.getPairSlugFormat ?? "",
                    style: styleW600S13.copyWith(color: ColorRes.darkBlue3),
                  ),
                  Text(
                    (coinData?.price ?? 0).toString(),
                    style: styleW400S12.copyWith(color: ColorRes.grey10),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${coinData?.price ?? "0"}",
                    style: styleW600S13.copyWith(
                        color: isPositive ? Colors.green : Colors.red),
                  ),
                  Text(
                    '\$${coinData?.price?.toStringAsFixed(4)}',
                    style: styleW400S12.copyWith(color: ColorRes.grey10),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color:
                        isPositive ? ColorRes.lightGreen2 : ColorRes.lightRed,
                  ),
                  child: Text(
                    '${isPositive ? "+" : ''}${6.71.toStringAsFixed(2)}%',
                    style: const TextStyle(
                      color: isPositive ? ColorRes.darkGreen : ColorRes.darkRed,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
