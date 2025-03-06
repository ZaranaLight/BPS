import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/login/login_controller.dart';
import 'package:bps_mobile/screens/auth/register/register_screen.dart';
import 'package:bps_mobile/service/biometric_service.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginController());
    return GetBuilder<LoginController>(
      id: "login",
      builder: (loginController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: loginController.loader,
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
                    SizedBox(height: 8.hh),

                    Text(
                      loginController.skipTabBar
                          ? "verify_your_identity".tr
                          : "welcome_back".tr,
                      style: styleW600S24,
                    ),

                    SizedBox(height: 10.hh),

                    Text(
                      loginController.skipTabBar
                          ? "verify_to_your_account".tr
                          : "login_to_your_account".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha:0.7),
                      ),
                    ),

                    SizedBox(height: 15.hh),

                    Visibility(
                      visible: !loginController.skipTabBar,
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 16.hh),
                        child: tabBar(),
                      ),
                    ),

                    loginController.selectedTab == 0
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                          loginController.selectCountry(
                                              data: country);
                                        },
                                      );
                                    },
                                    child:Container(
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
                                            loginController.country.flagEmoji,
                                            style: const TextStyle(fontSize: 45),
                                          ),
                                          SizedBox(width: 4.ww),
                                          SvgAsset(
                                            imagePath: AssetRes.downArrowIcon,
                                            height: 6.hh,
                                          ),
                                        ],
                                      ),
                                    )
                                  ),

                                  /// phone number textField
                                  Expanded(
                                    child: AppTextField(
                                      controller:
                                          loginController.phoneNumberController,
                                      errorText:
                                          loginController.phoneNumberError,
                                      hintText: "enter_your_phone_number".tr,
                                      onChange:
                                          loginController.onPhoneNumberChange,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.allow(
                                            RegExp('[0-9]')),
                                      ],
                                      textInputType: TextInputType.number,
                                      prefix: Center(
                                        child: Text(
                                          "+${loginController.country.phoneCode}",
                                          style: styleW500S17,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16.hh),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            ColorRes.black2.withValues(alpha:0),
                                            ColorRes.black2.withValues(alpha:0.5),
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.ww),
                                    child: Text("or".tr, style: styleW500S14),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            ColorRes.black2.withValues(alpha:0.5),
                                            ColorRes.black2.withValues(alpha:0),
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16.hh),
                              AppTextField(
                                controller: loginController.emailController,
                                textInputType: TextInputType.emailAddress,
                                header: "email_address".tr,
                                errorText: loginController.emailAddressError,
                                onChange: loginController.onEmailChange,
                                hintText: "enter_your_email".tr,
                              ),
                              SizedBox(height: 5.hh),
                            ],
                          )
                        : Center(
                            child: FutureBuilder<bool>(
                              future: BiometricService.isDeviceSupported(),
                              builder: (con, snapshot) {
                                if (loginController.isBioMetricLoading) {
                                  return  Image.asset(
                                    AssetRes.biometricImg,
                                    height: 127.hh,
                                  );
                                }
                                if (!snapshot.hasData) {
                                  return const SmallLoader();
                                }
                                if (snapshot.data == false) {
                                  return Padding(
                                    padding: EdgeInsets.only(top: 50.hh),
                                    child: Text(
                                      "Your device is not supported for biometric",
                                      textAlign: TextAlign.center,
                                      style: styleW600S24.copyWith(
                                          color: ColorRes.grey),
                                    ),
                                  );
                                }
                                return Column(
                                  children: [
                                    Image.asset(
                                      AssetRes.biometricImg,
                                      height: 137.hh,
                                    ),

                                    /// Space
                                    SizedBox(height: 29.hh),

                                    CommonAppButton(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 10.hh),
                                      title:
                                          "authentication_using_biometrics".tr,
                                      onTap: loginController
                                          .onAuthUsingBioMetricTap,
                                    ),

                                    /// Space
                                    SizedBox(height: 10.hh),

                                    InkWell(
                                      onTap: Get.back,
                                      child: RichText(
                                        text: TextSpan(
                                          text: "do_not_have_an_account".tr,
                                          style: styleW400S14.copyWith(
                                            color: ColorRes.black2
                                                .withValues(alpha:0.50),
                                          ),
                                          children: [
                                            TextSpan(
                                              text: " ${"sign_up".tr}",
                                              style: styleW500S14,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: loginController.selectedTab == 0
              ? SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.ww),
                        child: CommonAppButton(
                          title: loginController.skipTabBar
                              ? "verify_identity".tr
                              : "login".tr,
                          onTap: () {
                            loginController.onLoginTap();
                          },
                        ),
                      ),
                      SizedBox(height: 11.hh),
                      InkWell(
                        onTap: () {
                          Get.offAll(() => const RegisterScreen());
                        },
                        child: RichText(
                          text: TextSpan(
                            text: "do_not_have_an_account".tr,
                            style: styleW400S14.copyWith(
                              color: ColorRes.black2.withValues(alpha:0.50),
                            ),
                            children: [
                              TextSpan(
                                text: " ${"sign_up".tr}",
                                style: styleW500S14,
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 5.hh),
                      SizedBox(height: 11.hh),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        );
      },
    );
  }

  Widget tabBar() {
    return Center(
      child: Container(
        padding: EdgeInsets.all(7.26.ww),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(500),
          color: ColorRes.blue.withValues(alpha:0.14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            singleTab(0),
            singleTab(1),
          ],
        ),
      ),
    );
  }

  Widget singleTab(int index) {
    return GetBuilder<LoginController>(
      id: "login",
      builder: (controller) {
        return InkWell(
          onTap: () => controller.onTabChange(index),
          borderRadius: BorderRadius.circular(500),
          child: Container(
            width: 117,
            height: 34,
            decoration: BoxDecoration(
              color: controller.selectedTab == index
                  ? ColorRes.blue
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(500),
            ),
            child: Center(
              child: Text(
                index == 0 ? "phone_n_email".tr : "biometric".tr,
                style: styleW500S13.copyWith(
                  color: controller.selectedTab == index
                      ? ColorRes.white
                      : ColorRes.grey,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
