import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class CommonSelectCardView extends StatelessWidget {
  final String img;
  final String title;
  final VoidCallback onTap;
  const CommonSelectCardView(
      {super.key, required this.img, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.hh),
        width: 100.w,
        padding: EdgeInsets.all(16.ww),
        decoration: BoxDecoration(
            color: ColorRes.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: ColorRes.green4.withValues(alpha:0.08),
                  offset: const Offset(0, 20),
                  blurRadius: 90)
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgAsset(
              imagePath: img,
              height: 50.ww,
            ),
            SizedBox(width: 16.ww),
            Text(
              title,
              style: styleW500S16,
            ),
          ],
        ),
      ),
    );
  }
}
