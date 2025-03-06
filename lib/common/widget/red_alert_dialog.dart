import 'dart:ui';

import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/package/flutter_inset_box_shadow/flutter_inset_box_shadow.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:get/get.dart';

Future<bool> openRedAlertDialog({
  String? title,
  String? contentText,
  String? yesBtnText,
  String? noBtnText,
  VoidCallback? onYesBtnTap,
}) async {
  final result = await Get.dialog(
    BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20.ww),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(21),
        ),
        child: RedAlertDialog(
          title: title,
          contentText: contentText,
          yesBtnText: yesBtnText,
          noBtnText: noBtnText,
        ),
      ),
    ),
    barrierColor: ColorRes.black3.withValues(alpha: 0.29),
  );

  return result == true;
}

class RedAlertDialog extends StatelessWidget {
  const RedAlertDialog({
    super.key,
    this.title,
    this.contentText,
    this.yesBtnText,
    this.noBtnText,
  });

  final String? title;
  final String? contentText;
  final String? yesBtnText;
  final String? noBtnText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: ColorRes.white,
        boxShadow: [
          BoxShadow(
            color: ColorRes.black.withValues(alpha: 0.35),
            offset: const Offset(0, 3.57),
            blurRadius: 17,
            inset: true,
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 18.ww,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Space
          31.hh.spaceVertical,

          /// Title
          Text(
            title ?? "remove".tr,
            style: styleW500S25.copyWith(
              color: ColorRes.red4,
            ),
          ),

          /// Content Text
          Text(
            contentText ?? "",
            style: styleW400S14.copyWith(
              color: ColorRes.grey6,
            ),
          ),

          /// Space
          21.hh.spaceVertical,

          Row(
            children: [
              Expanded(
                child: OutlineAppButton(
                  height: 47,
                  title: yesBtnText,
                  padding: EdgeInsets.zero,
                  onTap: () => Get.back(result: true),
                ),
              ),

              /// Space
              24.ww.spaceHorizontal,

              Expanded(
                child: CommonAppButton(
                  height: 47,
                  title: noBtnText ?? "no".tr,
                  padding: EdgeInsets.zero,
                  bgColor: ColorRes.red4,
                  onTap: () => Get.back(result: false),
                ),
              ),
            ],
          ),

          /// Space
          30.hh.spaceVertical,
        ],
      ),
    );
  }
}
