import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/appbar_widget.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:bps_mobile/screens/pay/scan_pay_page.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/receive/receive_page.dart';
import 'package:bps_mobile/screens/asset_screen/asset_controller.dart';
import 'package:bps_mobile/screens/asset_screen/widget/balance_list.dart';
import 'package:bps_mobile/screens/dashboard/home/widget/home_decorated_box.dart';

class AssetsScreen extends StatelessWidget {
  const AssetsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(AssetController());
    return GetBuilder<AssetController>(
      id: "balances",
      builder: (controller) => SafeArea(
        child: StackedLoader(
          loading: controller.loader,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.ww),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10.hh),
                const AppBarWidget(isProfileShow: true),
                10.hh.spaceVertical,
                Text("smart_wallet".tr, style: styleW600S22),
                Container(
                  width: 100.w,
                  margin: EdgeInsets.only(top: 13.hh),
                  padding:
                      EdgeInsets.symmetric(vertical: 15.hh, horizontal: 37.ww),
                  decoration: BoxDecoration(
                    color: ColorRes.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: ColorRes.black.withValues(alpha: 0.15),
                          offset: const Offset(0, 4),
                          blurRadius: 35)
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      dropDown(controller: controller),
                      23.hh.spaceVertical,
                      Text("total_balance".tr, style: styleW400S14),
                      AutoSizeText(
                        "\$ ${GlobalData.totalWalletBalance ?? ""}",
                        style: styleW600S32,
                        maxLines: 1,
                        minFontSize: 10,
                        maxFontSize: 32,
                      ),
                    ],
                  ),
                ),
                16.hh.spaceVertical,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 31),
                  child: Row(
                    children: [
                      HomeDecoratedCardView(
                        title: "sendPay".tr,
                        img: AssetRes.sendPayIcon,
                        onClicked: () {
                          Get.to(() => const ScanPayPage());
                        },
                      ),
                      SizedBox(width: 20.ww),
                      HomeDecoratedCardView(
                        title: "deposit".tr,
                        img: AssetRes.depositIcon,
                        onClicked: () {
                          Get.to(() => const ReceivePage());
                        },
                      ),
                      SizedBox(width: 20.ww),
                      HomeDecoratedCardView(
                        title: "withdraw".tr,
                        img: AssetRes.withdrawIcon,
                        onClicked: () {},
                      ),
                    ],
                  ),
                ),
                16.hh.spaceVertical,
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: controller.isSearching
                      ? TextFormField(
                          key: const ValueKey(1),
                          controller: controller.searchController,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: "eg. BTC, ETH...",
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
                            suffixIcon: InkWell(
                              onTap: () {
                                controller.onChangeSearching();
                              },
                              child: Container(
                                margin: const EdgeInsets.all(14),
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: ColorRes.black,
                                  ),
                                ),
                                child: const SvgAsset(
                                  imagePath: AssetRes.closeIcon,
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
                        )
                      : Row(
                          key: const ValueKey(2),
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("balances".tr, style: styleW600S16),
                            InkWell(
                              onTap: () {
                                controller.onChangeSearching();
                              },
                              child: Row(
                                children: [
                                  SvgAsset(
                                    imagePath: AssetRes.searchIcon,
                                    color:
                                        ColorRes.black2.withValues(alpha: 0.5),
                                    height: 18.ww,
                                  ),
                                  SizedBox(width: 3.ww),
                                  Text(
                                    "search".tr,
                                    style: styleW400S14.copyWith(
                                      color: ColorRes.black2
                                          .withValues(alpha: 0.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                ),
                5.hh.spaceVertical,
                CoinBalancesListView(
                  assetController: controller,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget dropDown({
    required AssetController controller,
  }) {
    return DropdownSearch<String>(
      clickProps: ClickProps(
        borderRadius: BorderRadius.circular(20),
      ),
      mode: Mode.custom,
      items: (f, cs) => controller.currencyList,
      popupProps: PopupProps.menu(
        menuProps: const MenuProps(align: MenuAlign.bottomCenter),
        constraints: const BoxConstraints(minWidth: 128),
        fit: FlexFit.loose,
        itemBuilder: (context, item, isDisabled, isSelected) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            item,
            style: styleW500S16,
          ),
        ),
      ),
      dropdownBuilder: (ctx, selectedItem) {
        return Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(500),
              color: ColorRes.black.withValues(alpha: 0.14),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedItem ?? controller.currencyList[0],
                  style: styleW600S13,
                ),
                const SizedBox(width: 9.11),
                const SvgAsset(
                  imagePath: AssetRes.downArrowIcon2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
