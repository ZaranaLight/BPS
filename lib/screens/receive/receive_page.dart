import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/receive/receive_controller.dart';
import 'package:bps_mobile/screens/receive/receive_qr_page.dart';
import 'package:bps_mobile/screens/receive/receive_search_page.dart';
import 'package:bps_mobile/screens/receive/select_network_bottomsheet.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReceivePage extends StatelessWidget {
  const ReceivePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ReceiveController());
    return GetBuilder(
      init: ReceiveController(),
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
                    "receive".tr,
                    style: styleW600S22,
                  ),
                  const SizedBox(
                    height: 22,
                  ),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ColorRes.blue.withValues(alpha:.14),
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.isCryptoSelected = true;
                              controller.update();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.isCryptoSelected
                                    ? ColorRes.buttonColor
                                    : null,
                                borderRadius: BorderRadius.circular(29),
                              ),
                              height: 34,
                              width: 116,
                              child: Center(
                                child: Text(
                                  "Crypto",
                                  style: styleW500S12.copyWith(
                                    color: controller.isCryptoSelected
                                        ? ColorRes.white
                                        : ColorRes.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.isCryptoSelected = false;
                              controller.update();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: controller.isCryptoSelected == false
                                    ? ColorRes.buttonColor
                                    : null,
                                borderRadius: BorderRadius.circular(29),
                              ),
                              height: 34,
                              width: 116,
                              child: Center(
                                child: Text(
                                  "Bank",
                                  style: styleW500S12.copyWith(
                                    color: controller.isCryptoSelected == false
                                        ? ColorRes.white
                                        : ColorRes.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 22,
                  ),
                  Text(
                    "select_crypto".tr,
                    style: styleW500S16,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  InkWell(
                    onTap: () {
                      Get.to(() => const ReceiveSearchPage());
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
                          const SvgAsset(imagePath: AssetRes.searchIcon),
                          SizedBox(
                            width: 10.hh,
                          ),
                          Text(
                            "select_crypto".tr,
                            style: styleW400S16.copyWith(color: ColorRes.grey),
                          ),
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
                    title: "receive".tr,
                    onTap: () {
                      Get.to(() => const ReceiveQrPage());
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
