import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/pay/pay_controller.dart';
import 'package:bps_mobile/screens/pay/scan_page.dart';
import 'package:bps_mobile/screens/receive/select_network_bottomsheet.dart';
import 'package:bps_mobile/screens/receive_biometrics/confirm_order_page.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScanPayPage extends StatelessWidget {
  const ScanPayPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PayController());
    return GetBuilder(
      init: PayController(),
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "scan_pay".tr,
                    style: styleW600S22,
                  ),
                  const SizedBox(
                    height: 22,
                  ),
                  Column(
                    children: [
                      Text(
                        "${controller.usdt} USDT",
                        style: styleW600S22.copyWith(
                          fontSize: 39,
                          color: controller.usdt > 0
                              ? ColorRes.buttonColor
                              : ColorRes.grey5,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${"wallet_balance".tr}: ",
                            style: styleW400S14.copyWith(
                              color: ColorRes.black2.withValues(alpha:0.5),
                            ),
                          ),
                          Text(
                            "\$3,458.23",
                            style: styleW500S14.copyWith(
                              color: ColorRes.black2.withValues(alpha:0.5),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 22,
                  ),
                  Text(
                    "address".tr,
                    style: styleW500S16,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  InkWell(
                    onTap: () {
                      Get.to(() => const QRScanPage());
                    },
                    onLongPress: () {},
                    child: Container(
                      height: 58.hh,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: ColorRes.lightBlue,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.address.isEmpty
                                ? "long_press_to_paste".tr
                                : controller.address,
                            style: styleW400S16.copyWith(color: ColorRes.grey),
                          ),
                          const SvgAsset(
                            imagePath: AssetRes.scanIcon,
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 17,
                  ),
                  Text(
                    "select_network".tr,
                    style: styleW500S16,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  InkWell(
                    onTap: () {
                      Get.bottomSheet(
                        const SelectNetworkBottomsheet(),
                        isScrollControlled: true,
                      );
                    },
                    child: Container(
                      height: 58.hh,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: ColorRes.lightBlue,
                      ),
                      child: Row(
                        children: [
                          Text(
                            "select_network".tr,
                            style: styleW400S16.copyWith(color: ColorRes.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  CommonAppButton(
                    title: "pay".tr,
                    onTap: () {
                      Get.to(() => const ConfirmOrderPage(
                            isFromPay: true,
                          ));
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
