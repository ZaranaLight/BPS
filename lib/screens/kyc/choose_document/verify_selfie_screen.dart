import 'dart:io';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kyc/choose_document/choose_document_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyYourSelfieScreen extends StatelessWidget {
  const VerifyYourSelfieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ChooseDocumentController());
    return GetBuilder<ChooseDocumentController>(
      id: "verify_selfie",
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: SafeArea(
            bottom: false,
            child: StackedLoader(
              loading: controller.loader,
              child: SingleChildScrollView(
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
                            controller.selectedImg = null;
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
                      "verify_your_selfie".tr,
                      style: styleW600S24,
                    ),

                    /// Space
                    SizedBox(height: 10.hh),

                    Text(
                      "make_sure_entire_face_is_visible".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha:0.70),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 10.hh),

                    DottedBorder(
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(20),
                      dashPattern: const [5],
                      color: ColorRes.black2,
                      strokeWidth: 2,
                      child: SizedBox(
                        height: 453.hh,
                        width: 100.w,
                        child: controller.selectedImg == null
                            ? Center(
                                child: InkWell(
                                  onTap: controller.uploadSelfieBtn,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgAsset(
                                        imagePath: AssetRes.cameraImg2,
                                        height: 43.48.ww,
                                      ),
                                      SizedBox(width: 10.ww),
                                      Text(
                                        "please_upload_your_selfie".tr,
                                        style: styleW500S13,
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.file(File(controller.selectedImg!.path),
                                  width: 100.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 60.hh),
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
                    title: "upload_selfie".tr,
                    onTap: controller.submitSelfiePhoto,
                  ),
                ),
                SizedBox(height: 10.hh),
                InkWell(
                  onTap: controller.uploadSelfieBtn,
                  child: Text(
                    "retake".tr,
                    style: styleW400S16,
                  ),
                ),
                SizedBox(height: 20.hh),
              ],
            ),
          ),
        );
      },
    );
  }
}
