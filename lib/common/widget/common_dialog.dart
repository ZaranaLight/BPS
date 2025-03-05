import 'dart:ui';

import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void commonCustomDialog({required Widget child}) {
  Get.dialog(
    BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7,sigmaY: 7),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 2.ww),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Container(
          width: 335.ww,
          padding: EdgeInsets.symmetric(vertical: 31.hh, horizontal: 25.ww),
          decoration: BoxDecoration(
            color: ColorRes.white,
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: child,
        ),
      ),
    ),
  );
}
