import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/screens/kids/kids_access/widgtes/active_kids_screen.dart';
import 'package:bps_mobile/screens/kids/kids_access/widgtes/pending_kids_list.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:flip_card_swiper/flip_card_swiper.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_screen.dart';
import 'package:bps_mobile/screens/kids/kids_access/kid_access_controller.dart';
import 'package:bps_mobile/screens/kids/generate_smart_card/generate_smart_card_screen.dart';

class KidAccessPassScreen extends StatelessWidget {
  const KidAccessPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(KidsAccessController());
    return GetBuilder<KidsAccessController>(
      id: 'kids',
      builder: (kidsAccessController) {
        return StackedLoader(
          loading: kidsAccessController.loader,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: false,
              backgroundColor: Colors.transparent,
              title: Text(
                "kid".tr,
                style: styleW600S24,
              ),
              automaticallyImplyLeading: false,
            ),
            bottomNavigationBar: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: CommonAppButton(
                  title: "add_kid".tr,
                  onTap: () {
                    kidsAccessController.currentTab == 1
                        ? Get.to(
                            () => const GenerateSmartCardScreen(),
                          )
                        : Get.to(
                            () => const KidsScreen(),
                          );
                  },
                ),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Access".tr,
                    style: styleW700S30.copyWith(
                      color: ColorRes.black2,
                    ),
                  ),
                  Text(
                    "share_access_to_your_kid".tr,
                    style: styleW400S13.copyWith(
                      color: ColorRes.grey9,
                    ),
                  ),
                  16.hh.spaceVertical,
                  Row(
                    children: [
                      Builder(
                        builder: (context) {
                          bool isSelected =
                              kidsAccessController.currentTab == 0;
                          return AnimatedContainer(
                            width: 100,
                            duration: 300.milliseconds,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: ColorRes.buttonColor,
                              ),
                              borderRadius: BorderRadius.circular(25),
                              color: isSelected
                                  ? ColorRes.buttonColor
                                  : ColorRes.white,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                              child: InkWell(
                                onTap: () =>
                                    kidsAccessController.onTabChanged(0),
                                borderRadius: BorderRadius.circular(25),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  child: Center(
                                    child: Text(
                                      "active".tr,
                                      style: styleW600S16.copyWith(
                                        color: isSelected
                                            ? ColorRes.white
                                            : ColorRes.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      15.hh.spaceHorizontal,
                      Builder(
                        builder: (context) {
                          bool isSelected =
                              kidsAccessController.currentTab == 1;
                          return AnimatedContainer(
                            width: 100,
                            duration: 300.milliseconds,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: ColorRes.buttonColor,
                              ),
                              borderRadius: BorderRadius.circular(25),
                              color: isSelected
                                  ? ColorRes.buttonColor
                                  : ColorRes.white,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                              child: InkWell(
                                onTap: () =>
                                    kidsAccessController.onTabChanged(1),
                                borderRadius: BorderRadius.circular(25),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  child: Center(
                                    child: Text(
                                      "pending".tr,
                                      style: styleW600S16.copyWith(
                                        color: isSelected
                                            ? ColorRes.white
                                            : ColorRes.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  16.hh.spaceVertical,
                  if (kidsAccessController.currentTab == 0)
                    const ActiveKidsScreen()
                  else
                    const PendingKidsList(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
