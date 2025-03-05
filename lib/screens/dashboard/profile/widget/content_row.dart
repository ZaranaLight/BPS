import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class ContentRow extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const ContentRow({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 19.33.ww,vertical: 22.hh),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,style: styleW400S16.copyWith(color: ColorRes.black2),),
            SvgAsset(
              imagePath: AssetRes.arrowRight3,
              width: 19.33.ww,
            ),
          ],
        ),
      ),
    );
  }
}
