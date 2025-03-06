import 'dart:ui';

import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void openBiometricWarningDialog({
  VoidCallback? onCancelTap,
  VoidCallback? onEnableTap,
}) {
  Get.dialog(
    BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 2.ww),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(41),
        ),
        child: BiometricWarningDialog(
          onCancelTap: onCancelTap,
          onEnableTap: onEnableTap,
        ),
      ),
    ),
    barrierColor: ColorRes.black3.withValues(alpha:0.29),
    barrierDismissible: false,
  );
}

class BiometricWarningDialog extends StatelessWidget {
  final VoidCallback? onCancelTap;
  final VoidCallback? onEnableTap;

  const BiometricWarningDialog({
    super.key,
    this.onEnableTap,
    this.onCancelTap,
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
          /// Spacer
          SizedBox(height: 31.hh),

          Image.asset(
            AssetRes.biometricImg,
            height: 128.hh,
          ),

          /// Spacer
          SizedBox(height: 9.hh),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 42.88.ww,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "please_go_to_setting_to_enable_biometrics".tr,
                  style: styleW400S15.copyWith(
                    color: ColorRes.blue,
                    height: 0,
                  ),
                  textAlign: TextAlign.center,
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
                      onTap: onEnableTap,
                      borderRadius: BorderRadius.circular(50),
                      child: Center(
                        child: Text(
                          "enable_biometrics".tr,
                          style: styleW500S14.copyWith(color: ColorRes.white),
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  width: 249.ww,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onCancelTap,
                      borderRadius: BorderRadius.circular(50),
                      child: Center(
                        child: Text(
                          "cancel".tr,
                          style: styleW400S14.copyWith(
                            color: ColorRes.black2.withValues(alpha:0.50),
                            height: 0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                /// Spacer
                SizedBox(height: 22.27.ww),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
