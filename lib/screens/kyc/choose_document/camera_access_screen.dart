import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kyc/choose_document/choose_document_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllowCameraAccessScreen extends StatelessWidget {
  const AllowCameraAccessScreen({super.key});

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
                    onTap: (){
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
                "allow_camera_access".tr,
                style: styleW600S24,
              ),

              /// Space
              SizedBox(height: 10.hh),

              Text(
                "you_must_enable_camera_access".tr,
                style: styleW400S14.copyWith(
                  color: ColorRes.black2.withValues(alpha:0.70),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 22.hh),
                child: Center(
                  child: SvgAsset(
                    imagePath: AssetRes.cameraAccessImg,
                    height: 196.hh,
                    width: 216.ww,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "we_can_not_you_without_your_camera".tr,
              style: styleW400S14.copyWith(
                color: ColorRes.black2.withValues(alpha:0.50),
              ),
            ),

            /// Space
            SizedBox(height: 11.hh),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.ww),
              child: CommonAppButton(
                title: "enable_camera".tr,
                onTap: controller.enableCameraBtn,
              ),
            ),
            SizedBox(height: 5.hh),
          ],
        ),
      ),
    );
  }
}
