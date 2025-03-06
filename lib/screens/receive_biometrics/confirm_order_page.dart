import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/enter_security_pin_screen.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmOrderPage extends StatelessWidget {
  final bool isFromPay;

  const ConfirmOrderPage({super.key, required this.isFromPay});

  @override
  Widget build(BuildContext context) {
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
                        style: styleW500S14.copyWith(color: ColorRes.grey11),
                      ))
                ],
              ),
              Text(
                "confirm_order".tr,
                style: styleW600S22,
              ),
              const SizedBox(
                height: 8,
              ),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "you'll_receive".tr,
                          style: styleW400S14.copyWith(
                              color: ColorRes.black2.withValues(alpha:0.5)),
                        ),
                        Text(
                          "0.02 BTC",
                          style: styleW600S22.copyWith(
                              color: ColorRes.buttonColor),
                        ),
                        Text(
                          "= \$ 0.019999",
                          style: styleW400S14.copyWith(color: ColorRes.green2),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: ColorRes.green2.withValues(alpha:0.14),
                          borderRadius: BorderRadius.circular(50)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SvgAsset(imagePath: AssetRes.confirmIcon),
                          const SizedBox(
                            width: 8,
                          ),
                          Text(
                            "payment_secured".tr,
                            textAlign: TextAlign.start,
                            style: styleW500S11.copyWith(
                              color: ColorRes.green2,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 1, // Height of the container
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1, // Border width
                    color:
                        Colors.transparent, // Transparent base for the gradient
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
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "network".tr,
                          textAlign: TextAlign.start,
                          style: styleW400S14.copyWith(
                            color: ColorRes.grey,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: ColorRes.buttonColor.withValues(alpha:
                              0.14,
                            ),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Text(
                            "Bitcoin",
                            textAlign: TextAlign.start,
                            style: styleW500S13.copyWith(
                              color: ColorRes.buttonColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "address".tr,
                          textAlign: TextAlign.start,
                          style: styleW400S14.copyWith(
                            color: ColorRes.grey,
                          ),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: Text(
                            "oxf6f573ab0b8yhsjd8ehjdid9jdjdhdhji837hd7hd",
                            textAlign: TextAlign.end,
                            style: styleW500S14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "withdrawal_amount".tr,
                          textAlign: TextAlign.start,
                          style: styleW400S14.copyWith(
                            color: ColorRes.grey,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "0.02 BTC",
                            textAlign: TextAlign.end,
                            style: styleW500S14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "network_fee".tr,
                          textAlign: TextAlign.start,
                          style: styleW400S14.copyWith(
                            color: ColorRes.grey,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "0.00 USDT",
                            textAlign: TextAlign.end,
                            style: styleW500S14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "wallet".tr,
                          textAlign: TextAlign.start,
                          style: styleW400S14.copyWith(
                            color: ColorRes.grey,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "Funding Wallet",
                            textAlign: TextAlign.end,
                            style: styleW500S14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: ColorRes.black6.withValues(alpha:0.14),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info,
                            color: ColorRes.black6,
                          ),
                          SizedBox(
                            width: 8.ww,
                          ),
                          Expanded(
                            child: Text(
                              "confirm_order_info".tr,
                              textAlign: TextAlign.start,
                              style: styleW500S14.copyWith(
                                color: ColorRes.black6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              CommonAppButton(
                title: "confirm".tr,
                onTap: () {
                  Get.to(() => EnterSecurityPinScreen(
                        isBiometric: false,
                        from: isFromPay
                            ? PinScreenFrom.pay
                            : PinScreenFrom.receive,
                      ));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
