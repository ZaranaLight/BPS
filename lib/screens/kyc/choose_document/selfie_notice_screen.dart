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

class SelfieNoticeScreen extends StatelessWidget {
  const SelfieNoticeScreen({super.key});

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
                "take_selfie".tr,
                style: styleW600S24,
              ),

              /// Space
              SizedBox(height: 10.hh),

              Text(
                "we_will_compare_it_with_your_document".tr,
                style: styleW400S14.copyWith(
                  color: ColorRes.black2.withValues(alpha:0.70),
                ),
              ),

              /// Space
              SizedBox(height: 10.hh),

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
                      "face_forward_and_make_sure_your_eyes_sare_clearly_visible".tr,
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
                    imagePath: AssetRes.cameraImg2,
                    height: 43.48.ww,
                  ),
                  SizedBox(width: 10.ww),
                  Expanded(
                    child: Text(
                      "remove_your_glasses_if_necessary".tr,
                      style: styleW500S13,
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
              title: "next".tr,
              height: 61,
              onTap: controller.nextBtn
          ),
        ),
      ),
    );
  }
}
