import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class HomeDecoratedCardView extends StatelessWidget {
  final String title;
  final String img;
  final VoidCallback onClicked;

  const HomeDecoratedCardView({
    super.key,
    required this.title,
    required this.img,
    required this.onClicked,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onClicked,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14.5.hh),
          decoration: BoxDecoration(
            color: ColorRes.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                  color: ColorRes.black.withValues(alpha:0.15),
                  offset: const Offset(0, 4),
                  blurRadius: 35)
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SvgAsset(
                    imagePath: AssetRes.ellipseIcon,
                    height: 32.91.ww,
                  ),
                  SvgAsset(
                    imagePath: img,
                    height: 18.ww,
                  ),
                ],
              ),

              /// Space
              SizedBox(height: 5.hh),

              Center(
                child: Text(
                  title,
                  style: styleW400S11,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
