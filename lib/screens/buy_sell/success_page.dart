import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BuySellController>(
      id: "buy_sell_controller",
      init: BuySellController(),
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            style:
                                styleW500S14.copyWith(color: ColorRes.grey11),
                          ))
                    ],
                  ),
                ),
                Column(
                  children: [
                    const SvgAsset(imagePath: AssetRes.successIcon),
                    const SizedBox(height: 17),
                    Text(
                      "${"successfully".tr} ${controller.isBuying ? "bought".tr : "sold".tr}",
                      style: styleW600S22.copyWith(color: ColorRes.darkBlue3),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "0.00003381 BTC",
                      style: styleW400S24.copyWith(color: ColorRes.grey11),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      CommonAppButton(
                        title: "view_transaction".tr,
                        height: 50.hh,
                        padding: EdgeInsets.zero,
                        bgColor: ColorRes.lightBlue2,
                        style: styleW500S16.copyWith(color: ColorRes.black2),
                        onTap: () {
                          Get.back();
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CommonAppButton(
                        title: "close".tr,
                        height: 50.hh,
                        padding: EdgeInsets.zero,
                        bgColor: ColorRes.buttonColor,
                        style: styleW500S16.copyWith(color: ColorRes.white),
                        onTap: () {
                          Get.back();
                        },
                      ),
                      const SizedBox(
                        height: 32,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
