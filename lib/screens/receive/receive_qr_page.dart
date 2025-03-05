import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/receive/receive_controller.dart';
import 'package:bps_mobile/screens/receive_biometrics/receive_biometrics_value_page.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';

class ReceiveQrPage extends StatelessWidget {
  const ReceiveQrPage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  Text(
                    "Lorem network",
                    style: styleW400S13.copyWith(color: ColorRes.grey10),
                  ),
                  const SizedBox(
                    height: 34,
                  ),
                  SizedBox(
                    height: 200,
                    child: SfBarcodeGenerator(
                      value: 'www.Google.com',
                      symbology: QRCode(),
                    ),
                  ),
                  Container(
                    height: 1, // Height of the container
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1, // Border width
                        color: Colors
                            .transparent, // Transparent base for the gradient
                      ),
                      gradient: const LinearGradient(
                        begin: Alignment
                            .centerLeft, // Horizontal gradient (90deg in CSS)
                        end: Alignment.centerRight,
                        colors: [
                          Color(
                              0x0023292F), // rgba(35, 41, 47, 0) -> Transparent start
                          Color(
                              0x8035292F), // rgba(35, 41, 47, 0.5) -> Semi-transparent center
                          Color(
                              0x0023292F), // rgba(35, 41, 47, 0) -> Transparent end
                        ],
                        stops: [0.0, 0.52, 1.0], // Color stops
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "wallet_address".tr,
                            style:
                                styleW400S14.copyWith(color: ColorRes.grey10),
                          ),
                          Text(
                            "48394u83uc483jjds884334",
                            style: styleW400S16,
                          ),
                        ],
                      )),
                      Expanded(
                          child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                  border: Border.all(color: ColorRes.grey10),
                                  borderRadius: BorderRadius.circular(4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SvgAsset(imagePath: AssetRes.copyIcon),
                                  Text(
                                    "copy".tr,
                                    style: styleW500S16.copyWith(
                                        color: ColorRes.buttonColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                  border: Border.all(color: ColorRes.grey10),
                                  borderRadius: BorderRadius.circular(4)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SvgAsset(imagePath: AssetRes.shareIcon),
                                  Text(
                                    "share".tr,
                                    style: styleW500S16.copyWith(
                                        color: ColorRes.buttonColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )),
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Text(
                        "coin".tr,
                        style: styleW400S14.copyWith(color: ColorRes.grey10),
                      ),
                      const Spacer(),
                      Image.asset(
                        AssetRes.bitcoinIcon,
                        height: 25.ww,
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(
                        "Bitcoin",
                        style: styleW600S16,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Row(
                    children: [
                      Text(
                        "network".tr,
                        style: styleW400S14.copyWith(color: ColorRes.grey10),
                      ),
                      const Spacer(),
                      Text(
                        "Bitcoin",
                        style: styleW600S16,
                      ),
                    ],
                  ),
                  const Spacer(),
                  CommonAppButton(
                    title: "receive_biometrics".tr,
                    onTap: () {
                      Get.to(() => const ReceiveBiometricsValuePage());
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
