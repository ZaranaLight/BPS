import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_controller.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/profile_detail_screen.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/common_divider.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/content_row.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/decorated_card.dart';
import 'package:bps_mobile/screens/support/support/support_screen.dart';
import 'package:bps_mobile/service/pref_service.dart';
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
      builder: (profileController){
        return Scaffold(
          backgroundColor: ColorRes.white,
          body: StackedLoader(
            loading: profileController.loader,
            child: SafeArea(
              bottom: false,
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
                            style: styleW500S14.copyWith(color: ColorRes.grey11),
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
                          padding:
                          EdgeInsets.symmetric(horizontal: 16.ww, vertical: 24.hh),
                          child: Row(
                            children: [
                              Image.asset(
                                AssetRes.tempImg02,
                                height: 48.ww,
                                fit: BoxFit.cover,
                              ),
                              SizedBox(
                                width: 24.ww,
                              ),
                              Text(
                                "User",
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
                            horizontal: 12.5.ww, vertical: 24.hh),
                        child: Column(
                          children: [
                            ContentRow(
                              title: "Lorem Ipsum",
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "Lorem Ipsum",
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "KYC",
                              onTap: profileController.kycOnTap,
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "About us",
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "Terms & conditions",
                              onTap: () {},
                            ),
                            const CommonDivider(),
                            ContentRow(
                              title: "Help & support",
                              onTap: () {
                                // Get.back();
                                Get.off(() => const SupportScreen());
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// Space
                    SizedBox(height: 37.22.hh),

                    InkWell(
                      onTap: (){
                        PrefService.clear();
                        Get.offAll(() => const LoginScreen());
                      },
                      child: Center(
                        child: Text(
                          "logout".tr,
                          style: styleW500S17.copyWith(color: ColorRes.red),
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
