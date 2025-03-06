import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/model/otp_verification_arg_model.dart';
import 'package:bps_mobile/screens/auth/otp_verification/otp_verification_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

final FocusNode _otpFocus = FocusNode();

class OtpVerificationScreen extends StatelessWidget {
  final OtpVerificationArgModel? otpVerificationArgModel;
  final bool fromLoginScreen;

  OtpVerificationScreen(
      {super.key, this.otpVerificationArgModel, this.fromLoginScreen = false}) {
    final controller = Get.put(OtpVerificationController());
    controller.checkIsEmailScreen(fromLoginScreen,
        model: otpVerificationArgModel);
  }

  @override
  Widget build(BuildContext context) {
    Get.put(OtpVerificationController());
    return GetBuilder<OtpVerificationController>(
      id: "otp_verification",
      builder: (verificationController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: verificationController.loader,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    SizedBox(height: 14.hh),
                    const AppLogoWidget(),

                    /// Space
                    SizedBox(height: 47.hh),

                    fromLoginScreen
                        ? Text(
                            otpVerificationArgModel?.email != ""
                                ? "verify_your_email".tr
                                : "verify_your_phone_number".tr,
                            style: styleW600S24,
                          )
                        : Text(
                            verificationController.isEmailScreen
                                ? "verify_your_email".tr
                                : "verify_your_phone_number".tr,
                            style: styleW600S24,
                          ),

                    /// Space
                    SizedBox(height: 8.hh),

                    Text(
                      "code_has_been_sent".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha:0.70),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 7.hh),

                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: Row(
                        children: [
                          Text(
                            fromLoginScreen
                                ? (otpVerificationArgModel?.email == ""
                                    ? (otpVerificationArgModel?.phoneNumber ??
                                        "")
                                    : (otpVerificationArgModel?.email ?? ""))
                                : verificationController.isEmailScreen
                                    ? otpVerificationArgModel?.email ?? ""
                                    : otpVerificationArgModel?.phoneNumber ??
                                        "",
                            style: styleW500S14,
                          ),

                          /// space
                          SizedBox(width: 5.ww),
                          SvgAsset(
                            imagePath: AssetRes.editIcon,
                            height: 15.ww,
                          ),

                          /// space
                          SizedBox(width: 5.ww),

                          Text(
                            "Edit",
                            style: styleW400S14.copyWith(
                              color: ColorRes.blue,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Space
                    SizedBox(height: 47.hh),

                    Text(
                      "enter_otp".tr,
                      style: styleW600S24,
                    ),

                    /// Space
                    SizedBox(height: 17.hh),

                    /// text field
                    Pinput(
                      length: 6,
                      focusNode: _otpFocus,
                      controller: verificationController.otpController,
                      defaultPinTheme: PinTheme(
                        height: 50.ww,
                        width: 50.ww,
                        textStyle: styleW500S17,
                        decoration: BoxDecoration(
                          color: ColorRes.lightBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onCompleted: (value) {
                        verificationController.verifyBtn(onSuccess: (){
                          _otpFocus.requestFocus();
                        });
                      },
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
                      validator: (value) {
                        if (value != null) {
                          if (value.isEmpty) {
                            return "please_enter_otp".tr;
                          } else if (value.length < 6) {
                            return "please_enter_6_digit".tr;
                          }
                        }
                        return null;
                      },
                    ),

                    ErrorText(
                      text: verificationController.otpError,
                      topPadding: true,
                    ),

                    /// Space
                    SizedBox(height: 17.hh),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.ww),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CommonAppButton(
                  title: "verify".tr,
                  onTap: () {
                    verificationController.verifyBtn(
                      onSuccess: (){
                        _otpFocus.requestFocus();
                      }
                    );
                  },
                ),
                GetBuilder<OtpVerificationController>(
                  id: "otp_timer",
                  builder: (controller) {
                    if (controller.timerDuration.inSeconds < 1) {
                      return CommonAppButton(
                        title: "resend_code".tr,
                        bgColor: Colors.transparent,
                        textColor: ColorRes.buttonColor,
                        onTap: verificationController.resendApiFunction,
                      );
                    }
                    return Padding(
                      padding: EdgeInsets.only(bottom: 10.hh, top: 14.hh),
                      child: RichText(
                        text: TextSpan(
                          text: "resend_code_in".tr,
                          style: styleW400S13.copyWith(
                            color: ColorRes.black2.withValues(alpha:0.50),
                          ),
                          children: [
                            TextSpan(
                              text:
                                  " ${controller.timerDuration.inSeconds.toString().padLeft(2, "0")} sec"
                                      .tr,
                              style: styleW500S13,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
