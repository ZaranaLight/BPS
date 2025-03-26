import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/home/home_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:flutter/material.dart';
import '../../utils/color_res.dart';
import '../methods.dart';
import 'image_widgets.dart';

class AppBarWidget extends StatelessWidget {
  final Color? logoColor;
  final bool? isProfileShow;
  const AppBarWidget({super.key, this.logoColor, this.isProfileShow});

  @override
  Widget build(BuildContext context) {
    HomeController homeController = HomeController();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SvgAsset(
          imagePath: AssetRes.appLogo,
          height: 60.hh,
          color: logoColor,
        ),
        if (isProfileShow ?? false)
          InkWell(
            onTap: homeController.onProfileTap,
            // onTap: () {},
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                CachedImage(
                  userData?.profileImage,
                  height: 50.ww,
                  width: 50.ww,
                  boarderRadius: 500,
                  fit: BoxFit.cover,
                  errorWidget: Image.asset(
                    AssetRes.userProfile,
                    height: 50.ww,
                    width: 50.ww,
                  ),
                ),
                Positioned(
                  right: 8,
                  child: Container(
                    height: 8.ww,
                    width: 8.ww,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: ColorRes.red),
                  ),
                )
              ],
            ),
          ),
      ],
    );
  }
}
