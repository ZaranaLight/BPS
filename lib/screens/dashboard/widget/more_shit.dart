import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/dashboard_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MoreShit extends StatelessWidget {
  const MoreShit({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      id: 'dashboard',
      builder: (controller) {
        return DraggableScrollableSheet(
          initialChildSize: 0,
          maxChildSize: 0.68,
          minChildSize: 0,
          expand: false,
          snap: true,
          controller: controller.draggableScrollableController,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              physics: const ClampingScrollPhysics(),
              child: SizedBox(
                height: 60.h,
                child: Column(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: controller.minimizeMoreSheet,
                        child: Container(
                          height: 100.h,
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                    Container(
                      width: 100.w,
                      decoration: BoxDecoration(
                        color: ColorRes.white,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: const Offset(0, -4),
                            color: ColorRes.black.withValues(alpha:0.12),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Column(
                          children: [
                          /*  decoratedTile(
                              AssetRes.marketIcon,
                              "markets".tr,
                              controller.onSmartCardSelect,
                            ),*/
                            decoratedTile(
                              AssetRes.shopIcon,
                              "business".tr,
                              controller.onBusinessSelect,
                            ),
                            userData?.role == "KID" ? const SizedBox():
                            decoratedTile(
                              AssetRes.kidsIcon,
                              "kids".tr,
                              controller.onKidsSelect,
                            ),
                            SizedBox(height: 20.ww),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget decoratedTile(String img, String text, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 19.ww),
          child: Row(
            children: [
              SizedBox(width: 32.ww),
              SvgAsset(
                imagePath: img,
                height: 24.ww,
              ),
              SizedBox(width: 10.87.ww),
              Expanded(
                child: Text(
                  text,
                  style: styleW400S14.copyWith(color: ColorRes.darkBlue2),
                ),
              ),
              SizedBox(width: 10.87.ww),
              SvgAsset(
                imagePath: AssetRes.nextIcon2,
                height: 10.ww,
              ),
              SizedBox(width: 32.ww),
            ],
          ),
        ),
      ),
    );
  }
}
