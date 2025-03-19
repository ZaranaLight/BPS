import 'package:auto_size_text_field/auto_size_text_field.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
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
                          style: styleW500S14.copyWith(color: ColorRes.grey11),
                        ),
                      )
                    ],
                  ),
                  Center(
                    child: AutoSizeTextField(
                      controller: controller.amtController,
                      decoration: InputDecoration(
                        hintText: "0.0 BTC",
                        hintStyle:
                            styleW600S48.copyWith(color: ColorRes.grey10),
                        fillColor: ColorRes.white,
                        filled: true,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.ww, vertical: 18.hh),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                      fullwidth: false,
                      minFontSize: 24,
                      minWidth: 280,
                      style: const TextStyle(fontSize: 64),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  CommonAppButton(
                    title: "continue".tr,
                    onTap: () {
                      Get.to(
                        () => const ConfirmOrderPage(
                          isFromPay: false,
                        ),
                      );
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
