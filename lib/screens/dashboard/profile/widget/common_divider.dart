import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class CommonDivider extends StatelessWidget {
  const CommonDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      width: 100.w,
      color: ColorRes.dividerColor,
    );
  }
}
