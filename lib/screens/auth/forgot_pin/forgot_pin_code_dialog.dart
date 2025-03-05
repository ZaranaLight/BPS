import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/forgot_pin/forgot_pin_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class ForgotPinCodeDialog extends StatelessWidget {
  const ForgotPinCodeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgotPinController());
    return GetBuilder<ForgotPinController>(
        id: 'forgot_pin',
        builder: (forgotPinController) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Material(
                    color: Colors.transparent,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: SvgAsset(
                        imagePath: AssetRes.closeIcon,
                        height: 16.ww,
                      ),
                    ),
                  ),
                ],
              ),

              Center(
                child: Text(
                  "set_new_pin".tr,
                  style: styleW600S20,
                ),
              ),

              /// Space
              SizedBox(height: 20.hh),

              /// Title
              Text(
                "enter_new_pin_code".tr,
                style: styleW500S14,
              ),

              /// Space
              SizedBox(height: 14.hh),

              /// textField
              Pinput(
                length: 6,
                controller: forgotPinController.enterPinController,
                defaultPinTheme: PinTheme(
                  height: 50.ww,
                  width: 50.ww,
                  textStyle: styleW500S17,
                  decoration: BoxDecoration(
                    color: ColorRes.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                focusedPinTheme: PinTheme(
                  height: 50.ww,
                  width: 50.ww,
                  textStyle: styleW500S17,
                  decoration: BoxDecoration(
                    color: ColorRes.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ColorRes.black2),
                  ),
                ),
                onChanged: forgotPinController.onSecurityPinChange,
                autofocus: true,
                forceErrorState: true,
                crossAxisAlignment: CrossAxisAlignment.center,
                keyboardType: TextInputType.number,
              ),

              ErrorText(
                text: forgotPinController.setPinError,
                topPadding: true,
              ),

              /// Space
              SizedBox(height: 26.hh),

              _ConfirmMPINView(
                forgotPinController: forgotPinController,
              ),

              /// Space
              SizedBox(height: 26.hh),

              CommonAppButton(
                title: "set_new_pin_code".tr,
                onTap: forgotPinController.setNewPinCodeBtn,
              )
            ],
          );
        });
  }
}

class _ConfirmMPINView extends StatelessWidget {
  final ForgotPinController forgotPinController;

  const _ConfirmMPINView({required this.forgotPinController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "confirm_new_PIN_code".tr,
          style: styleW500S14,
        ),

        /// Space
        SizedBox(height: 14.hh),

        /// textField
        Pinput(
          length: 6,
          controller: forgotPinController.confirmPinController,
          defaultPinTheme: PinTheme(
            height: 50.ww,
            width: 50.ww,
            textStyle: styleW500S17,
            decoration: BoxDecoration(
              color: ColorRes.lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          focusedPinTheme: PinTheme(
            height: 50.ww,
            width: 50.ww,
            textStyle: styleW500S17,
            decoration: BoxDecoration(
              color: ColorRes.lightBlue,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ColorRes.black2),
            ),
          ),
          autofocus: true,
          forceErrorState: true,
          crossAxisAlignment: CrossAxisAlignment.center,
          keyboardType: TextInputType.number,
        ),

        ErrorText(
          text: forgotPinController.confirmPinError,
          topPadding: true,
        ),
      ],
    );
  }
}
