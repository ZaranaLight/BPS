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
import 'package:bps_mobile/screens/kids/kids_access/kid_access_con.dart';
import 'package:bps_mobile/screens/kids/generate_smart_card/generate_smart_card_screen.dart';

class KidAccessPassScreen extends StatelessWidget {
  const KidAccessPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(KidsAccessController());
    return GetBuilder<KidsAccessController>(
      id: 'kids',
      builder: (kidsAccessController) {
        return Scaffold(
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
                  kidsAccessController.tab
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
          body: SingleChildScrollView(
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
                    AnimatedContainer(
                      width: 100,
                      duration: 300.milliseconds,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ColorRes.buttonColor,
                        ),
                        borderRadius: BorderRadius.circular(25),
                        color: kidsAccessController.tab
                            ? ColorRes.white
                            : ColorRes.buttonColor,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(25),
                        child: InkWell(
                          onTap: () =>
                              kidsAccessController.onTabChanged(value: false),
                          borderRadius: BorderRadius.circular(25),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: Text(
                                "active".tr,
                                style: styleW600S16.copyWith(
                                  color: kidsAccessController.tab
                                      ? ColorRes.black
                                      : ColorRes.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    15.hh.spaceHorizontal,
                    AnimatedContainer(
                      width: 100,
                      duration: 300.milliseconds,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ColorRes.buttonColor,
                        ),
                        borderRadius: BorderRadius.circular(25),
                        color: kidsAccessController.tab
                            ? ColorRes.buttonColor
                            : ColorRes.white,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(25),
                        child: InkWell(
                          onTap: () =>
                              kidsAccessController.onTabChanged(value: true),
                          borderRadius: BorderRadius.circular(25),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: Text(
                                "pending".tr,
                                style: styleW600S16.copyWith(
                                  color: kidsAccessController.tab
                                      ? ColorRes.white
                                      : ColorRes.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                16.hh.spaceVertical,
                Container(
                  padding: EdgeInsets.all(15.hh),
                  decoration: BoxDecoration(
                    color: ColorRes.buttonColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const SvgAsset(imagePath: AssetRes.person),
                          7.ww.spaceHorizontal,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "John",
                                style: styleW600S16.copyWith(
                                  color: ColorRes.white,
                                ),
                              ),
                              Text(
                                "Active since 12 Dec 2023",
                                style: styleW400S12.copyWith(
                                  color: ColorRes.white,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      if (!kidsAccessController.tab) 40.hh.spaceVertical,
                      if (kidsAccessController.tab)
                        const SizedBox.shrink()
                      else
                        FlipCardSwiper(
                          cardData: kidsAccessController.cards,
                          onCardChange: (newIndex) {},
                          onCardCollectionAnimationComplete: (value) {},
                          cardBuilder: (context, index, visibleIndex) {
                            final card = kidsAccessController.cards[index];
                            return Container(
                              width: double.infinity,
                              height: 90,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: card['color'],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                children: [
                                  const SvgAsset(
                                    imagePath: AssetRes.miniCard,
                                  ),
                                  16.hh.spaceHorizontal,
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        card['cardType'],
                                        style: styleW500S16,
                                      ),
                                      Text(
                                        card['number'],
                                        style: styleW400S12,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      14.hh.spaceVertical,
                      Container(
                        width: MediaQuery.of(context).size.width,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: ColorRes.grey18),
                        ),
                        child: Text(
                          "view".tr,
                          style: styleW400S12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
