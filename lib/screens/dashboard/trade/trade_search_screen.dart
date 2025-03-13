import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_controller.dart';
import 'package:bps_mobile/screens/dashboard/trade/widgets/crypto_item.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TradeSearchScreen extends StatelessWidget {
  const TradeSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<TradeController>(
        builder: (controller) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "search_coin".tr,
                            hintStyle: styleW400S16,
                            prefixIcon: SizedBox(
                              height: 22.hh,
                              width: 22.hh,
                              child: const Center(
                                child: SvgAsset(
                                  imagePath: AssetRes.searchIcon,
                                ),
                              ),
                            ),
                            fillColor: ColorRes.lightBlue,
                            filled: true,
                            contentPadding: EdgeInsets.zero,
                            border: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: ColorRes.grey13,
                                width: 1,
                              ),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                            ),
                            focusedErrorBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: ColorRes.grey13,
                                width: 1,
                              ),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 12.ww,
                      ),
                      CommonAppButton(
                        title: "cancel".tr,
                        height: 30.hh,
                        width: 75.ww,
                        padding: EdgeInsets.zero,
                        bgColor: ColorRes.lightBlue2,
                        style:
                            styleW400S14.copyWith(color: ColorRes.buttonColor),
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(),
                const SizedBox(
                  height: 6,
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 10.hh, horizontal: 16.ww),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "search_in_trade".tr,
                        style: styleW400S12.copyWith(color: ColorRes.grey9),
                      ),
                      Text(
                        "matching_results".tr,
                        style: styleW600S16.copyWith(color: ColorRes.darkBlue3),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      if (index >=
                          (controller.tradeCoinModel?.data ?? []).length) {
                        if ((controller.tradeCoinModel?.totalPages ?? 0) <=
                            (int.tryParse(
                                controller.tradeCoinModel?.page ?? "") ??
                                0)) {
                          return const SizedBox();
                        }
                        if (!controller.tradeApiCalling) {
                          controller.getCoinList();
                        }
                        return SizedBox(
                          height: 100.hh,
                          child: const SmallLoader(),
                        );
                      }
                      return CryptoItem(
                        coinData: controller.tradeCoinModel?.data?[index],
                        fromSearch: false,
                      );
                    },
                    separatorBuilder: (context, index) {
                      return const Divider(
                        color: ColorRes.grey9,
                        thickness: 1,
                        height: 0,
                      );
                    },
                    itemCount:
                    (controller.tradeCoinModel?.data?.length ?? 0) + 1,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
