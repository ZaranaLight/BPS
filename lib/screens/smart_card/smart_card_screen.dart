import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';
import 'package:bps_mobile/screens/smart_card/widget/smart_card_carousel.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/transactions_kids.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/topup_bottom_sheet.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/deduct_bottom_sheet.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/setlimit_bottom_sheet.dart';
import '../../common/widget/appbar_widget.dart';

class SmartCardScreen extends StatelessWidget {
  const SmartCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(KidsController());
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 10.ww, left: 16.ww, right: 16.ww),
                child: const AppBarWidget(isProfileShow: true),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      10.ww.spaceVertical,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "smart_card".tr,
                              style: styleW600S20,
                            ),
                          ],
                        ),
                      ),
                      10.hh.spaceVertical,
                      const SmartCardCarousel(),
                      carouselDot(controller: controller),
                      Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: ColorRes.lightGrey,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: ColorRes.white,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Total balance",
                                        style: styleW400S13.copyWith(
                                          color: ColorRes.grey9,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: ColorRes.lightBlue3,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          children: [
                                            Text(
                                              "USD",
                                              style: styleW600S10.copyWith(
                                                color: ColorRes.buttonColor,
                                              ),
                                            ),
                                            const Icon(
                                              Icons.keyboard_arrow_down_outlined,
                                              size: 15,
                                              color: ColorRes.buttonColor,
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "\$503,989.03",
                                    style: styleW600S20,
                                  ),
                                  Container(
                                    height: 1,
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          ColorRes.black2.withValues(alpha: 0),
                                          ColorRes.black2.withValues(alpha: 0.5),
                                          ColorRes.black2.withValues(alpha: 0),
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "spending_limit".tr,
                                    style: styleW400S13.copyWith(
                                      color: ColorRes.grey9,
                                    ),
                                  ),
                                  Text(
                                    "\$504,000.00",
                                    style: styleW600S20.copyWith(
                                      color: ColorRes.grey11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            12.hh.spaceVertical,
                            userData?.role == "KID"
                                ? const SizedBox()
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        commonButton(
                                          name: 'topUP'.tr,
                                          svg: AssetRes.topUP,
                                          onTap: () async {
                                            await openTopUpBottomSheet(
                                              context,
                                              controller,
                                            );
                                          },
                                        ),
                                        commonButton(
                                          name: 'deduct_funds'.tr,
                                          svg: AssetRes.deductFund,
                                          onTap: () async {
                                            await openDeductBottomSheet(
                                              context,
                                              controller,
                                            );
                                          },
                                        ),
                                        commonButton(
                                          name: 'set_limit'.tr,
                                          svg: AssetRes.setLimit,
                                          onTap: () async {
                                            await openSetLimitBottomSheet(
                                              context,
                                              controller,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  )
                          ],
                        ),
                      ),
                      lockYourCard(controller: controller),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: Text(
                          "Transaction".tr,
                          style: styleW500S16,
                        ),
                      ),
                      const KidsTransactions(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget carouselDot({
    required KidsController controller,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: controller.carouselImages.asMap().entries.map((entry) {
        return GestureDetector(
          onTap: () => controller.carouselController.animateToPage(entry.key),
          child: Container(
            width: controller.currentDotIndex == entry.key ? 7 : 5,
            height: controller.currentDotIndex == entry.key ? 7 : 5,
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorRes.grey9,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget commonButton({
    required String name,
    required String svg,
    required Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: ColorRes.lightBlue3,
            child: SvgAsset(imagePath: svg),
          ),
          5.hh.spaceVertical,
          Text(
            name,
            style: styleW500S12.copyWith(
              color: ColorRes.grey9,
            ),
          ),
        ],
      ),
    );
  }

  Widget lockYourCard({required KidsController controller}) {
    return ListTile(
      title: Text(
        "lock_your_card_temporarily".tr,
        style: styleW600S15.copyWith(
          color: ColorRes.grey11,
        ),
      ),
      subtitle: Text(
        "switch_off_setting_pause_all_transactions".tr,
        style: styleW400S11.copyWith(
          color: ColorRes.grey11,
        ),
      ),
      trailing: Transform.scale(
        scale: 0.8,
        child: CupertinoSwitch(
          value: controller.switchValue,
          onChanged: (bool value) => controller.switchChanged(value: value),
          activeTrackColor: CupertinoColors.activeGreen,
        ),
      ),
    );
  }
}
