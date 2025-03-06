import 'package:bps_mobile/common/loader.dart';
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

class UploadDocumentScreen extends StatelessWidget {
  const UploadDocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ChooseDocumentController());
    return GetBuilder<ChooseDocumentController>(
      id: "upload_doc",
      builder: (uploadDocController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: SafeArea(
            bottom: false,
            child: StackedLoader(
               loading: uploadDocController.loader,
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

                    Text(
                      "verify_your_identity".tr,
                      style: styleW600S24,
                    ),

                    /// Space
                    SizedBox(height: 10.hh),

                    Text(
                      "make_sure_your_details_are_clear_and_unobstructed".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha:0.70),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 10.hh),

                    Text("front".tr, style: styleW500S16),

                    /// Space
                    SizedBox(height: 10.hh),

                    Container(
                      height: 190.71.ww,
                      width: 100.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorRes.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: InkWell(
                          onTap: uploadDocController.uploadDocumentFunction,
                          child: Builder(
                            builder: (context) {
                              if (uploadDocController.frontIdImg != null) {
                                return Image.file(
                                  uploadDocController.frontIdImg!,
                                  height: 190.71.ww,
                                  width: 100.w,
                                  fit: BoxFit.cover,
                                );
                              }
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgAsset(
                                      imagePath: AssetRes.cameraImg2,
                                      height: 43.48.ww,
                                    ),
                                    SizedBox(width: 10.ww),
                                    Text(
                                      "please_upload_your_front_photo_of_your_doc"
                                          .tr,
                                      style: styleW500S13,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    ErrorText(
                      text: uploadDocController.frontDocError,
                      topPadding: true,
                    ),

                    /// Space
                    SizedBox(height: 10.hh),

                    Text("back".tr, style: styleW500S16),

                    Container(
                      margin: EdgeInsets.only(top: 10.hh),
                      height: 190.71.ww,
                      width: 100.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: ColorRes.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: InkWell(
                          onTap: (){
                            uploadDocController.uploadDocumentFunction(isFront: false);
                          },
                          child: Builder(
                            builder: (context) {
                              if (uploadDocController.backIddImg != null) {
                                return Image.file(
                                  uploadDocController.backIddImg!,
                                  height: 190.71.ww,
                                  width: 100.w,
                                  fit: BoxFit.cover,
                                );
                              }
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgAsset(
                                      imagePath: AssetRes.cameraImg2,
                                      height: 43.48.ww,
                                    ),
                                    SizedBox(width: 10.ww),
                                    Text(
                                      "please_upload_your_back_photo_of_your_doc"
                                          .tr,
                                      style: styleW500S13,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    ErrorText(
                      text: uploadDocController.backDocError,
                      topPadding: true,
                    ),

                    /// Space
                    SizedBox(height: 32.hh),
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
                    title: "upload_document".tr,
                    onTap: uploadDocController.uploadDocumentBtn,
                  ),
                ),
                SizedBox(height: 10.hh),
                InkWell(
                  onTap: uploadDocController.retakeDocumentFunction,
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
