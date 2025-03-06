import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/register/register_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RegisterController());
    return GetBuilder<RegisterController>(
      id: "register",
      builder: (registerController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: registerController.loader,
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    SizedBox(height: 14.hh),
                    const AppLogoWidget(),

                    /// Space
                    SizedBox(height: 29.hh),

                    Text(
                      "create_your_free_account_now".tr,
                      style: styleW600S24,
                    ),

                    SizedBox(height: 16.hh),

                    Text("phone_number".tr, style: styleW500S16),

                    SizedBox(height: 8.hh),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              showPhoneCode: true,
                              onSelect: (Country country) {
                                registerController.selectCountry(data: country);
                              },
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 10.ww),
                            padding: EdgeInsets.symmetric(horizontal: 10.5.ww,vertical: 2.hh),
                            decoration: BoxDecoration(
                              color: ColorRes.lightBlue,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  registerController.country.flagEmoji,
                                  style: const TextStyle(fontSize: 45),
                                ),
                                SizedBox(width: 4.ww),
                                SvgAsset(
                                  imagePath: AssetRes.downArrowIcon,
                                  height: 6.hh,
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// phone number textField
                        Expanded(
                          child: AppTextField(
                            controller: registerController.phoneNumberController,
                            errorText: registerController.phoneNumberError,
                            hintText: "enter_your_phone_number".tr,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                            ],
                            textInputType: TextInputType.number,
                            prefix: Center(
                              child: Text(
                                "+${registerController.country.phoneCode}",
                                style: styleW500S17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.hh),

                    AppTextField(
                      controller: registerController.emailController,
                      textInputType: TextInputType.emailAddress,
                      header: "email_address".tr,
                      errorText: registerController.emailAddressError,
                      hintText: "enter_your_email".tr,
                    ),

                    SizedBox(height: 16.hh),

                    RichText(
                        text: TextSpan(
                            text: "referral_code".tr,
                            style: styleW500S16,
                            children: [
                          TextSpan(
                              text: " (Optional)",
                              style: styleW500S14.copyWith(
                                  color: ColorRes.black2.withValues(alpha:0.50)),
                              recognizer: TapGestureRecognizer()..onTap = () {})
                        ])),

                    SizedBox(height: 8.hh),

                    AppTextField(
                      controller: registerController.referralNumberController,
                      hintText: "enter_your_referral_number".tr,
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.ww),
                  child: CommonAppButton(
                    title: "create_account".tr,
                    onTap: () {
                      registerController.createAccountBtn();
                    },
                  ),
                ),
                SizedBox(height: 11.hh),
                InkWell(
                  onTap: registerController.onLoginTap,
                  child: RichText(
                    text: TextSpan(
                      text: "already_have_an_account".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha:0.50),
                      ),
                      children: [
                        TextSpan(
                          text: " login".tr,
                          style: styleW500S14,
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 11.hh),
              ],
            ),
          ),
        );
      },
    );
  }
}
