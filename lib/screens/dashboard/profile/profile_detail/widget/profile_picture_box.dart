import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/image_widgets.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/profile_detail_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePictureBox extends StatelessWidget {
  const ProfilePictureBox({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileDetailController>(
      id: "loader",
      builder: (controller) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
          child: Container(
            width: 100.w,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  ColorRes.buttonColor,
                  ColorRes.lightGreen,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  SizedBox(height: 5.hh),
                  Row(
                    children: [
                      /// Space
                      16.ww.spaceHorizontal,

                      Text(
                        "profile".tr,
                        style: styleW600S20.copyWith(
                          color: ColorRes.white,
                        ),
                      ),

                      /// Space
                      const Spacer(),

                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: controller.onBackBtnTap,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 18.ww,
                              vertical: 22.hh,
                            ),
                            child: Text(
                              "back".tr,
                              style: styleW500S14.copyWith(
                                color: ColorRes.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// Space
                  14.hh.spaceVertical,

                  InkWell(
                    onTap: controller.onProfileImgSelect,
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(500),
                          child: Builder(
                            builder: (con) {
                              if (controller.profilePicture != null) {
                                return Image.file(
                                  controller.profilePicture!,
                                  height: 104.ww,
                                  width: 104.ww,
                                  fit: BoxFit.cover,
                                );
                              }
                              return CachedImage(
                                userData?.profileImage,
                                height: 104.ww,
                                width: 104.ww,
                                boarderRadius: 500,
                                fit: BoxFit.cover,
                                errorWidget: Image.asset(
                                  AssetRes.userProfile,
                                  height: 104.ww,
                                  width: 104.ww,
                                ),
                              );
                            },
                          ),
                        ),
                        Container(
                          height: 34.ww,
                          width: 34.ww,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(500),
                            color: ColorRes.buttonColor,
                            border: Border.all(
                              color: ColorRes.white,
                              width: 2,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: SvgAsset(
                            imagePath: AssetRes.cameraIcon,
                            height: 20.ww,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Space
                  16.hh.spaceVertical,

                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: controller.onAddNameTap,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          userData?.role == "KID" ? const SizedBox():
                          SvgAsset(
                            imagePath: !controller.isNameEditMode
                                ? AssetRes.addCircleIcon
                                : AssetRes.editIcon2,
                            height: 20.ww,
                          ),

                          /// Space
                          8.ww.spaceHorizontal,

                          Text(
                            !controller.isNameEditMode
                                ? "add_name".tr
                                : "${controller.firstName} ${controller.lastName ?? ""}",
                            style: styleW400S20.copyWith(
                              color: ColorRes.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Space
                  24.hh.spaceVertical,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
