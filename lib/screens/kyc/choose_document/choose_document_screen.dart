import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kyc/choose_document/choose_document_controller.dart';
import 'package:bps_mobile/screens/kyc/choose_document/widget/common_select_card_view.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChooseDocumentScreen extends StatelessWidget {
  const ChooseDocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ChooseDocumentController());
    return GetBuilder<ChooseDocumentController>(
      id: "choose_doc",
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AppLogoWidget(),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Text(
                          "back".tr,
                          style: styleW400S16.copyWith(color: ColorRes.black2),
                        ),
                      ),
                    ],
                  ),

                  /// Space
                  SizedBox(height: 10.hh),

                  Text(
                    "verify_your_identity".tr,
                    style: styleW600S24,
                  ),

                  /// Space
                  SizedBox(height: 10.hh),

                  Text(
                    "choose_your_document".tr,
                    style: styleW400S14.copyWith(
                      color: ColorRes.black2.withValues(alpha:0.70),
                    ),
                  ),

                  /// Space
                  SizedBox(height: 10.hh),

                  CommonSelectCardView(
                    title: "identity_card".tr,
                    img: AssetRes.identityCardImg,
                    onTap: controller.verifyIdentityOnTap,
                  ),
                  CommonSelectCardView(
                      title: "drivers_license".tr,
                      img: AssetRes.driverLicenseImg,
                      onTap: controller.verifyIdentityOnTap),
                  CommonSelectCardView(
                      title: "passport".tr,
                      img: AssetRes.passportImg,
                      onTap: controller.verifyIdentityOnTap),
                  CommonSelectCardView(
                      title: "residence_permit".tr,
                      img: AssetRes.passportImg,
                      onTap: controller.verifyIdentityOnTap),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Visibility(
            visible: true,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Constants.horizontalPadding,
                  vertical: 5.hh,
                ),
                child: CommonAppButton(
                    title: "submit".tr,
                    height: 61,
                    onTap: (){}
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
