import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kyc/choose_document/choose_document_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CameraAccessDeniedScreen extends StatelessWidget {
  const CameraAccessDeniedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ChooseDocumentController());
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
                "camera_access_denied".tr,
                style: styleW600S24,
              ),

              /// Space
              SizedBox(height: 10.hh),

              Text(
                "we_can_not_verify_you".tr,
                style: styleW400S14.copyWith(
                  color: ColorRes.black2.withValues(alpha:0.70),
                ),
              ),

              /// Space
              SizedBox(height: 23.hh),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgAsset(
                    imagePath: AssetRes.cameraImg2,
                    height: 43.48.ww,
                  ),
                  SizedBox(width: 10.ww),
                  Expanded(
                    child: Text(
                      "you_can_recover_camera_access".tr,
                      style: styleW500S13,
                    ),
                  )
                ],
              ),

              SizedBox(height: 20.hh),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgAsset(
                    imagePath: AssetRes.settingImg,
                    height: 43.48.ww,
                  ),
                  SizedBox(width: 10.ww),
                  Expanded(
                    child: Text.rich(
                      // "go_to_app_setting".tr,
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "go_to_app_setting".tr,
                            style: styleW500S13,
                          ),
                          const WidgetSpan(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(11, 0, 11, 3),
                              child: SvgAsset(
                                imagePath: AssetRes.arrowRight2,
                                width: 17,
                              ),
                            ),
                          ),
                          TextSpan(
                            text: "enable_camera_access_for_this_app".tr,
                            style: styleW500S13,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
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
              title: "enable_in_setting".tr,
              height: 61,
              onTap: controller.enableSettingBtn
          ),
        ),
      ),
    );
  }
}
