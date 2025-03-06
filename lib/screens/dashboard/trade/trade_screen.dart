import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_controller.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_search_screen.dart';
import 'package:bps_mobile/screens/dashboard/trade/widgets/crypto_item.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/styles.dart';

class TradeScreen extends StatelessWidget {
  const TradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TradeController());
    return SafeArea(
      bottom: false,
      child: GetBuilder<TradeController>(
        id: "trade_controller",
        builder: (controller) {
          return StackedLoader(
            loading: controller.loader,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppLogoWidget(),
                      SizedBox(height: 12.hh),
                      Row(
                        children: [
                          Text(
                            "trade".tr,
                            style: styleW600S22,
                          ),
                        ],
                      ),
                      SizedBox(height: 15.hh),
                      TextField(
                        onTap: () {
                          Get.to(() => const TradeSearchScreen());
                        },
                        readOnly: true,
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
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          focusedErrorBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorRes.grey13,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      TabBar(
                        controller: controller.tabController,
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        indicatorSize: TabBarIndicatorSize.tab,
                        dividerColor: ColorRes.grey14,
                        labelStyle:
                            styleW600S13.copyWith(color: ColorRes.buttonColor),
                        unselectedLabelStyle:
                            styleW400S13.copyWith(color: ColorRes.grey9),
                        tabs: [
                          Tab(text: "all_coins".tr),
                          Tab(text: "favourites".tr),
                          Tab(text: "top_gainers".tr),
                        ],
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
                        if (!controller.isApiCalling) {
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
