import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:flutter/material.dart';

class AppLogoWidget extends StatelessWidget {
  final Color? logoColor;
  const AppLogoWidget({super.key, this.logoColor});

  @override
  Widget build(BuildContext context) {
    return SvgAsset(
      imagePath: AssetRes.appLogo,
      height: 60.hh,
      color: logoColor,
    );
  }
}
