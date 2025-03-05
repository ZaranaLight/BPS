import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_page.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CryptoListView extends StatelessWidget {
  const CryptoListView({super.key, required this.cryptoList, this.fromSearch});
  final List<Crypto> cryptoList;
  final bool? fromSearch;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
          itemBuilder: (context, index) {
            final crypto = cryptoList[index];
            final isPositive = crypto.change >= 0;
            return InkWell(
              onTap: () {
                if (fromSearch == true) {
                  Get.back();
                }
                Get.to(() => BuySellPage(crypto: crypto));
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: CircleAvatar(
                        child: Text(
                          crypto.name[0],
                        ), // Display the first letter of the crypto name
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
                            crypto.pair,
                            style: styleW600S13.copyWith(
                                color: ColorRes.darkBlue3),
                          ),
                          Text(
                            'Vol \$${crypto.volume.toStringAsFixed(2)}B',
                            style:
                                styleW400S12.copyWith(color: ColorRes.grey10),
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
                            "${crypto.price}",
                            style: styleW600S13.copyWith(
                                color: isPositive ? Colors.green : Colors.red),
                          ),
                          Text(
                            '\$${crypto.price.toStringAsFixed(4)}',
                            style:
                                styleW400S12.copyWith(color: ColorRes.grey10),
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
                            color: isPositive
                                ? ColorRes.lightGreen2
                                : ColorRes.lightRed,
                          ),
                          child: Text(
                            '${isPositive ? "+" : ''}${crypto.change.toStringAsFixed(2)}%',
                            style: TextStyle(
                              color: isPositive
                                  ? ColorRes.darkGreen
                                  : ColorRes.darkRed,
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
          },
          separatorBuilder: (context, index) => const Divider(
                color: ColorRes.grey9,
                thickness: 1,
                height: 0,
              ),
          itemCount: cryptoList.length),
    );
  }
}
