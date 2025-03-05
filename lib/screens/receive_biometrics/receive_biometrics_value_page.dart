import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/receive_biometrics/confirm_order_page.dart';
import 'package:bps_mobile/screens/receive_biometrics/receive_biometrics_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReceiveBiometricsValuePage extends StatelessWidget {
  const ReceiveBiometricsValuePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ReceiveBiometricsController());
    return GetBuilder(
      init: ReceiveBiometricsController(),
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  const TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "0.0",
                      suffix: Text("BTC"),
                    ),
                  ),
                  CommonAppButton(
                    title: "continue".tr,
                    onTap: () {
                      Get.to(() => const ConfirmOrderPage(
                            isFromPay: false,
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
