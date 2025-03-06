import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kyc/verify_your_identity/verify_your_identity_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyYourIdentityScreen extends StatelessWidget {
  const VerifyYourIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyIdentityController());
    return GetBuilder<VerifyIdentityController>(
      id: "verify_identity",
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.ww),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Space
                  SizedBox(height: 10.hh),
                  const AppLogoWidget(),

                  Text(
                    "verify_your_identity".tr,
                    style: styleW600S24,
                  ),

                  /// Space
                  SizedBox(height: 10.hh),

                  Text(
                    "it_should_take_few_minutes".tr,
                    style: styleW400S14.copyWith(
                      color: ColorRes.black2.withValues(alpha:0.70),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 22.hh),
                    child: Center(
                      child: SvgAsset(
                        imagePath: AssetRes.verifyIdentity,
                        height: 196.hh,
                        width: 216.ww,
                      ),
                    ),
                  ),

                  Text(
                    "${"use_your_device_to_take_photograph".tr}:",
                    style: styleW500S22,
                  ),

                  /// Space
                  SizedBox(height: 12.hh),

                  Text(
                    "use_clean_and_valid_documents".tr,
                    style: styleW400S16.copyWith(color: ColorRes.black2),
                  ),

                  /// Space
                  SizedBox(height: 6.hh),


                  Padding(
                    padding: EdgeInsets.only(left: 15.ww),
                    child: Text(
                      "• ${"your_identity_document".tr}",
                      style: styleW400S16.copyWith(color: ColorRes.black2),
                    ),
                  ),

                  /// Space
                  SizedBox(height: 6.hh),

                  Padding(
                    padding: EdgeInsets.only(left: 15.ww),
                    child: Text(
                      "• ${"your_face".tr}",
                      style: styleW400S16.copyWith(color: ColorRes.black2),
                    ),
                  ),


                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
                vertical: 5.hh,
              ),
              child: CommonAppButton(
                title: "choose_document".tr,
                height: 61,
                onTap: controller.chooseDocBtn
              ),
            ),
          ),
        );
      },
    );

  }
}
