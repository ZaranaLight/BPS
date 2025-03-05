import 'dart:ui';

import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void openSuccessDialog({
  String? title,
  String? content,
  String? submitText,
  String? image,
  VoidCallback? onSubmitTap,
}) {
  Get.dialog(
    BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7,sigmaY: 7),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 2.ww),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(41),
        ),
        child: SuccessDialog(
          title: title,
          content: content,
          submitText: submitText,
          img: image,
          onSubmitTap: onSubmitTap,
        ),
      ),
    ),
    barrierColor: ColorRes.black3.withValues(alpha: 0.29),
  );
}

class SuccessDialog extends StatelessWidget {
  final String? title;
  final String? content;
  final String? submitText;
  final String? img;
  final VoidCallback? onSubmitTap;

  const SuccessDialog({
    super.key,
    this.title,
    this.content,
    this.submitText,
    this.img,
    this.onSubmitTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 335.ww,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(41),
        color: ColorRes.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            img ?? AssetRes.successImg,
            height: 235.ww,
            width: 332.ww,
            fit: BoxFit.cover,
            alignment: const Alignment(0.0, -0.6),
          ),

          /// Spacer
          // SizedBox(height: 7.hh),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 42.88.ww,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title ?? "successful".tr,
                  style: styleW500S32.copyWith(
                    color: ColorRes.blue,
                    height: 0,
                  ),
                ),

                Text(
                  content ?? "",
                  textAlign: TextAlign.center,
                  style: styleW400S13.copyWith(
                    color: ColorRes.grey6,
                  ),
                ),

                /// Spacer
                SizedBox(height: 13.hh),

                Container(
                  width: 249.ww,
                  height: 44.87,
                  decoration: BoxDecoration(
                    color: ColorRes.buttonColor,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onSubmitTap,
                      borderRadius: BorderRadius.circular(50),
                      child: Center(
                        child: Text(
                          submitText ?? "done".tr,
                          style: styleW500S14.copyWith(color: ColorRes.white),
                        ),
                      ),
                    ),
                  ),
                ),

                /// Spacer
                SizedBox(height: 31.27.ww),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
