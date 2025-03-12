import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/image_widgets.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_controller.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/common_divider.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/content_row.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/decorated_card.dart';
import 'package:bps_mobile/screens/support/support/support_screen.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return GetBuilder<ProfileController>(
      id: "profile",
      builder: (profileController) {
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: profileController.loader,
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Space
                    SizedBox(height: 10.hh),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "profile".tr,
                          style: styleW500S20,
                        ),
                        InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Text(
                            "back".tr,
                            style:
                                styleW500S14.copyWith(color: ColorRes.grey11),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20.hh),

                    /// profile nane & photo
                    ProfileDecoratedCard(
                      child: InkWell(
                        onTap: profileController.onProfileTap,
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.ww, vertical: 24.hh),
                          child: Row(
                            children: [
                              CachedImage(
                                userData?.profileImage,
                                height: 48.ww,
                                width: 48.ww,
                                boarderRadius: 500,
                                fit: BoxFit.cover,
                                errorWidget: Image.asset(
                                  AssetRes.userProfile,
                                  height: 48.ww,
                                  width: 48.ww,
                                ),
                              ),
                              SizedBox(
                                width: 24.ww,
                              ),
                              Text(
                                userData?.toFullName ?? "User",
                                style: styleW400S20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 28.hh),

                    ProfileDecoratedCard(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.5.ww,
                          vertical: 14.hh,
                        ),
                        child: Column(
                          children: [
                            ContentRow(
                              title: "change_languages".tr,
                              onTap: profileController.onChangeLanguageTap,
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "Lorem Ipsum",
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "kyc_cap".tr,
                              onTap: profileController.kycOnTap,
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "about_us".tr,
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "terms_n_conditions".tr,
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "help_n_support".tr,
                              onTap: () {
                                // Get.back();
                                Get.off(() => const SupportScreen());
                              },
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "delete_account".tr,
                              isRedTheme: true,
                              onTap: profileController.onDeleteAccTap,
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 18.hh),

                    InkWell(
                      onTap: profileController.logoutUser,
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 15.hh),
                        child: Center(
                          child: Text(
                            "logout".tr,
                            style: styleW500S17.copyWith(color: ColorRes.red),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
