import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/asset_screen/assets_screen.dart';
import 'package:bps_mobile/screens/dashboard/dashboard_controller.dart';
import 'package:bps_mobile/screens/dashboard/home/home_screen.dart';
import 'package:bps_mobile/screens/dashboard/trade/trade_screen.dart';
import 'package:bps_mobile/screens/dashboard/widget/more_shit.dart';
import 'package:bps_mobile/screens/dummy_screen.dart';
import 'package:bps_mobile/screens/smart_card/smart_card_screen.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DashboardController());
    return Scaffold(
      bottomNavigationBar: bottomBar(),
      floatingActionButton: centerSwapBtn(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: Stack(
        children: [
          GetBuilder<DashboardController>(
            id: 'dashboard',
            builder: (controller) {
              if (controller.currentPage == 0) {
                return const HomeScreen();
              } else if (controller.currentPage == 1) {
                return const TruncatedHtmlWidget(htmlContent: "<p><span style=\"color: rgb(36, 36, 36); font-family: &quot;Aptos Narrow&quot;, Calibri, &quot;sans-serif&quot;, &quot;Mongolian Baiti&quot;, &quot;Microsoft Yi Baiti&quot;, &quot;Javanese Text&quot;, &quot;Yu Gothic&quot;; font-size: 14.6667px; white-space-collapse: preserve;\">flower arrangement with money box</span></p>");
              } else if (controller.currentPage == 2) {
                return const TradeScreen();
              } else if (controller.currentPage == 3) {
                return const SmartCardScreen();
              }
              return const SizedBox();
            },
          ),
          const Positioned.fill(
            child: MoreShit(),
          ),
        ],
      ),
    );
  }

  Widget bottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: ColorRes.white,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -4),
            color: ColorRes.black.withValues(alpha: 0.12),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          bottomBarItem(AssetRes.homeIcon, "home".tr, 0),
          bottomBarItem(AssetRes.assetIcon, "asset".tr, 1),
          bottomBarItem(AssetRes.swapIcon, "trade".tr, 2),
          bottomBarItem(AssetRes.cardIcon, "smart_card".tr, 3),
          bottomBarItem(AssetRes.moreUpIcon, "more".tr, 4),
        ],
      ),
    );
  }

  Widget bottomBarItem(String image, String name, int index) {
    return GetBuilder<DashboardController>(
      id: 'dashboard',
      builder: (controller) {
        bool isSelected = false;
        if (index == 4) {
          isSelected = controller.isMoreShitOpen;
        } else {
          isSelected = index == controller.currentPage;
        }
        return Expanded(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => controller.onBottomBarChange(index),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 21.ww),
                    if (index == 2)
                      SizedBox(height: 24.ww, width: 24.ww)
                    else if (index == 4)
                      SvgAsset(
                        imagePath: isSelected
                            ? AssetRes.moreDownIcon
                            : AssetRes.moreUpIcon,
                        height: 24.ww,
                      )
                    else
                      SvgAsset(
                        imagePath: image,
                        height: 24.ww,
                        color:
                            isSelected ? ColorRes.buttonColor : ColorRes.grey11,
                      ),
                    SizedBox(height: 6.ww),
                    Text(
                      name,
                      style: isSelected
                          ? styleW500S12.copyWith(color: ColorRes.buttonColor)
                          : styleW400S12.copyWith(color: ColorRes.grey11),
                    ),
                    SizedBox(height: 11.ww),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget centerSwapBtn() {
    return Padding(
      padding: EdgeInsets.only(top: 25.ww),
      child: GetBuilder<DashboardController>(
        id: 'dashboard',
        builder: (controller) {
          return SizedBox(
            width: 57.ww,
            height: 57.ww,
            child: FloatingActionButton(
              onPressed: () => controller.onBottomBarChange(2),
              backgroundColor: ColorRes.buttonColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(500),
              ),
              elevation: controller.currentPage == 2 ? 6 : 0,
              child: SvgAsset(
                imagePath: AssetRes.swapIcon,
                height: 38.ww,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget tempPageData(String name) {
    return Center(
      child: Text(name, style: styleW500S32),
    );
  }
}
