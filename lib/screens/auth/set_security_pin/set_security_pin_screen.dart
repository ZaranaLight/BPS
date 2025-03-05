import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/set_security_pin/set_security_pin_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class SetSecurityPinScreen extends StatelessWidget {
  const SetSecurityPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SetSecurityPinController());
    return GetBuilder<SetSecurityPinController>(
      id: "set_security",
      builder: (setSecurityController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: setSecurityController.loader,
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
                    SizedBox(height: 36.hh),

                    Text(
                      "set_your_pin".tr,
                      style: styleW600S24,
                    ),

                    /// Space
                    SizedBox(height: 79.hh),

                    Center(
                      child: Text(
                        "enter_pin_code".tr,
                        style: styleW500S16,
                      ),
                    ),

                    /// Space
                    SizedBox(height: 25.hh),

                    /// enter pin
                    Center(
                      child: Pinput(
                        length: 6,
                        controller:
                            setSecurityController.securityController,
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
                            border: Border.all(color: ColorRes.black2,width: 2),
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
                        autofocus: true,
                        onChanged: setSecurityController.onSecurityPinChange,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        keyboardType: TextInputType.number,
                      ),
                    ),

                    SizedBox(height: 30.hh),

                    _ConfirmMPINView(setSecurityController: setSecurityController),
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
                    title: "confirm".tr,
                    onTap: () {
                      setSecurityController.confirmBtn();
                    },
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

class _ConfirmMPINView extends StatelessWidget {
  final SetSecurityPinController setSecurityController;
  const _ConfirmMPINView({required this.setSecurityController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            "enter_your_confirm_pin_code".tr,
            style: styleW500S16,
          ),
        ),

        SizedBox(height: 22.hh),

        /// confirm pin
        Center(
          child: Pinput(
            length: 6,
            controller:
            setSecurityController.confirmPinController,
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
                border: Border.all(color: ColorRes.black2,width: 2),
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
            onCompleted: (value){
              setSecurityController.confirmBtn();
            },
            autofocus: true,
            crossAxisAlignment: CrossAxisAlignment.center,
            keyboardType: TextInputType.number,
          ),
        ),

        ErrorTextCenter(
          text: setSecurityController.setPinError,
          topPadding: true,
        ),
      ],
    );
  }
}

