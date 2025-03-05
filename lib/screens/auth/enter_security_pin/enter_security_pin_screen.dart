import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/enter_security_pin/enter_security_pin_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

enum PinScreenFrom { pay, receive, auth }

class EnterSecurityPinScreen extends StatelessWidget {
  final bool isBiometric;
  final PinScreenFrom from;
  EnterSecurityPinScreen(
      {super.key, required this.isBiometric, required this.from}) {
    final controller = Get.put(EnterSecurityPinController());
    controller.from = from;
    controller.checkBiometricFun(isBio: isBiometric);
  }

  @override
  Widget build(BuildContext context) {
    Get.put(EnterSecurityPinController());
    return GetBuilder<EnterSecurityPinController>(
      id: "enter_security",
      builder: (enterSecurityController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: enterSecurityController.loader,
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
                    SizedBox(height: 58.hh),

                    Center(
                      child: Text(
                        "enter_pin_code".tr,
                        style: styleW500S16,
                      ),
                    ),

                    /// Space
                    SizedBox(height: 25.hh),

                    Center(
                      child: Pinput(
                        length: 6,
                        controller: enterSecurityController.securityController,
                        obscureText: true,
                        obscuringCharacter: " ",
                        cursor: const SizedBox(),
                        defaultPinTheme: PinTheme(
                          height: 20.ww,
                          width: 20.ww,
                          margin: EdgeInsets.symmetric(horizontal: 5.ww),
                          decoration: BoxDecoration(
                            color: ColorRes.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorRes.black2,
                              width: 2,
                            ),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          height: 20.ww,
                          width: 20.ww,
                          margin: EdgeInsets.symmetric(horizontal: 5.ww),
                          decoration: BoxDecoration(
                            color: ColorRes.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorRes.black2,
                              width: 2,
                            ),
                          ),
                        ),
                        submittedPinTheme: PinTheme(
                          height: 20.ww,
                          width: 20.ww,
                          margin: EdgeInsets.symmetric(horizontal: 5.ww),
                          textStyle: styleW500S17,
                          decoration: BoxDecoration(
                            color: ColorRes.buttonColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: ColorRes.buttonColor),
                          ),
                        ),
                        onCompleted: (value) {
                          enterSecurityController.onSubmitTap();
                        },
                        autofocus: true,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        keyboardType: TextInputType.number,
                      ),
                    ),

                    ErrorTextCenter(
                      text: enterSecurityController.pinErrorText,
                      topPadding: true,
                    ),

                    /// Space
                    SizedBox(height: 20.hh),

                    Center(
                      child: InkWell(
                        onTap: () {
                          enterSecurityController.onForgotOtpTap(
                              context: context);
                        },
                        child: Padding(
                          padding: EdgeInsets.all(5.hh),
                          child: Text(
                            "forgot_pin_code".tr,
                            style: styleW400S16.copyWith(
                              color: ColorRes.buttonColor,
                              decoration: TextDecoration.underline,
                              decorationColor: ColorRes.buttonColor,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.ww),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// confirm button
                  CommonAppButton(
                    title: "submit".tr,
                    onTap: enterSecurityController.onSubmitTap,
                  ),

                  SizedBox(height: 10.hh),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
