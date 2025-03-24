import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/profile_detail_controller.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/widget/profile_picture_box.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/common_divider.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileDetailController());
    return Scaffold(
      bottomNavigationBar: GetBuilder<ProfileDetailController>(
        id: "loader",
        builder: (context) {
          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
                vertical: 5.hh,
              ),
              child: CommonAppButton(
                height: 61,
                padding: EdgeInsets.zero,
                title: "continue".tr,
                enabled: controller.isContinueBtnEnable,
                onTap: controller.onContinueTap,
              ),
            ),
          );
        },
      ),
      body: GetBuilder<ProfileDetailController>(
        id: "loader",
        builder: (controller) {
          return StackedLoader(
            loading: controller.loader,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const ProfilePictureBox(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Constants.horizontalPadding,
                    ),
                    child: Column(
                      children: [
                        detailCell(
                          title: "email".tr,
                          image: AssetRes.smsIcon,
                          value: userData?.email ?? "",
                        ),

                        /// Divider
                        const CommonDivider(),

                        detailCell(
                          title: "phone_number".tr,
                          image: AssetRes.callIcon,
                          value: userData?.phoneNoWithCC,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget detailCell({
    String? title,
    required String image,
    String? value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Space
        16.hh.spaceVertical,

        Text(
          title ?? "",
          style: styleW400S16.copyWith(
            color: ColorRes.black7,
          ),
        ),

        /// Space
        14.hh.spaceVertical,

        Row(
          children: [
            /// Image
            Container(
              height: 43.48.ww,
              width: 43.48.ww,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorRes.blue.withValues(
                  alpha: 0.12,
                ),
              ),
              child: SvgAsset(
                imagePath: image,
                height: 24.ww,
              ),
            ),

            10.ww.spaceHorizontal,

            Expanded(
              child: Text(
                value ?? "",
                style: styleW500S14.copyWith(
                  color: ColorRes.black2,
                ),
              ),
            ),
          ],
        ),

        /// Space
        14.hh.spaceVertical,
      ],
    );
  }
}
