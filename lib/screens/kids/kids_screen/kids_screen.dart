import 'package:get/get.dart';
import '../../../utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/red_alert_dialog.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/carousel_kids.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/transactions_kids.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/topup_bottom_sheet.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/deduct_bottom_sheet.dart';
import 'package:bps_mobile/screens/kids/kids_screen/widgets/setlimit_bottom_sheet.dart';

class KidsScreen extends StatelessWidget {
  const KidsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(KidsController());
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: ColorRes.white,
            title: Text("kid_details".tr, style: styleW600S20),
            centerTitle: false,
            automaticallyImplyLeading: false,
            actions: [
              backButton(),
            ],
          ),
          body: SingleChildScrollView(
            primary: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CarouselKids(),
                5.hh.spaceVertical,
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
                      Row(
                        children: [
                          const SvgAsset(imagePath: AssetRes.person),
                          10.hh.spaceHorizontal,
                          Expanded(
                            child: Text(
                              "John Wick",
                              style: styleW600S15.copyWith(
                                color: ColorRes.buttonColor,
                              ),
                            ),
                          ),
                          PopupMenuButton(
                            color: ColorRes.white,
                            borderRadius: BorderRadius.circular(9),
                            onSelected: (value) async {
                              if (value == "1") {
                                await openRedAlertDialog(
                                  title: "remove".tr,
                                  contentText:
                                      "are_you_sure_you_want_to_remove_your_kid"
                                          .tr,
                                  yesBtnText: "yes_remove".tr,
                                  noBtnText: "no".tr,
                                );
                              }
                            },
                            icon: const Icon(
                              Icons.more_vert,
                              color: ColorRes.grey10,
                            ),
                            itemBuilder: (BuildContext bc) {
                              return [
                                PopupMenuItem(
                                  value: '1',
                                  child: Row(
                                    children: [
                                      const SvgAsset(
                                          imagePath: AssetRes.deleteIcon),
                                      10.ww.spaceHorizontal,
                                      Text(
                                        "Remove account",
                                        style: styleW500S14.copyWith(
                                          color: ColorRes.red,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ];
                            },
                          )
                        ],
                      ),
                      const Divider(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "phone_number".tr,
                            style: styleW400S12.copyWith(
                              color: ColorRes.grey9,
                            ),
                          ),
                          Text(
                            "1234567890",
                            style: styleW400S12.copyWith(
                              color: ColorRes.buttonColor,
                            ),
                          ),
                        ],
                      ),
                      10.hh.spaceVertical,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "email_ID".tr,
                            style: styleW400S12.copyWith(
                              color: ColorRes.grey9,
                            ),
                          ),
                          Text(
                            "demo@gmail.com",
                            style: styleW400S12.copyWith(
                              color: ColorRes.buttonColor,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 30),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                          color: ColorRes.grey9,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        size: 15,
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
                              margin: const EdgeInsets.symmetric(vertical: 10),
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
                      15.hh.spaceVertical,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  padding: const EdgeInsets.all(15),
                  child: Text(
                    "Transaction".tr,
                    style: styleW500S16,
                  ),
                ),
                const KidsTransactions(),
              ],
            ),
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

  Widget backButton() {
    /// Back Button
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: Get.back,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 18.ww,
            vertical: 13.hh,
          ),
          child: Text(
            "back".tr,
            style: styleW500S14.copyWith(
              color: ColorRes.grey3,
            ),
          ),
        ),
      ),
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
              color: ColorRes.grey11,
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
          color: ColorRes.buttonColor,
        ),
      ),
      subtitle: Text(
        "switch_off_setting_pause_all_transactions".tr,
        style: styleW400S11.copyWith(
          color: ColorRes.buttonColor,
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
