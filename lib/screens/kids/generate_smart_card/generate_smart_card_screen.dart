import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/kids/generate_smart_card/widget/smart_card_dailog.dart';

class GenerateSmartCardScreen extends StatelessWidget {
  const GenerateSmartCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
            Container(
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(bottom: 15, left: 15, right: 15),
              decoration: BoxDecoration(
                color: ColorRes.lightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: ColorRes.grey14,
                        child: SvgAsset(imagePath: AssetRes.person),
                      ),
                      9.hh.spaceHorizontal,
                      Expanded(
                        child: Text(
                          "John Wick",
                          style: styleW600S15.copyWith(
                            color: ColorRes.buttonColor,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.more_vert,
                        color: ColorRes.grey5,
                      ),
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
                  Stack(
                    alignment: Alignment.center,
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
                                    horizontal: 7,
                                    vertical: 2,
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
                                          size: 14)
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
                              "spending_limit",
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
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Container(
                            width: double.infinity,
                            height: 150,
                            color: Colors.white.withValues(
                              alpha: 0.2,
                            ),
                          ),
                        ),
                      ),
                      const GenerateSmartCardDialogBox(),
                    ],
                  ),
                  12.hh.spaceVertical,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        commonButton(
                          name: 'topUP'.tr,
                          svg: AssetRes.topUP,
                          onTap: () {},
                        ),
                        commonButton(
                          name: 'deduct_funds'.tr,
                          svg: AssetRes.deductFund,
                          onTap: () {},
                        ),
                        commonButton(
                          name: 'set_limit'.tr,
                          svg: AssetRes.setLimit,
                          onTap: () {},
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                "Transactions".tr,
                style: styleW500S16,
              ),
            ),
            trans(),
          ],
        ),
      ),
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
            backgroundColor: ColorRes.grey12,
            child: SvgAsset(
              imagePath: svg,
              color: ColorRes.grey10,
            ),
          ),
          5.hh.spaceVertical,
          Text(
            name,
            style: styleW500S12.copyWith(
              color: ColorRes.grey18,
            ),
          ),
        ],
      ),
    );
  }

  Widget trans() {
    return ListView.builder(
      itemCount: 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        // if No transaction no found Image
        // Image.asset(AssetRes.noTransaction);
        return Column(
          children: [
            Image.asset(
              AssetRes.noTransaction,
              height: 290,
            ),
            Text(
              "no_transaction".tr,
              style: styleW500S17.copyWith(
                color: ColorRes.grey18,
              ),
            )
          ],
        );
        // ListTile(
        //   leading: SvgPicture.asset(
        //       index % 2 == 0 ? AssetRes.credit : AssetRes.debit),
        //   title: Text(
        //     index % 2 == 0 ? "topUP".tr : "deduct_funds".tr,
        //     style: styleW500S14,
        //   ),
        //   subtitle: Text(
        //     "11/29/2023, 3:30PM",
        //     style: styleW400S11.copyWith(color: ColorRes.grey9),
        //   ),
        //   trailing: Padding(
        //     padding: const EdgeInsets.only(top: 12),
        //     child: Column(
        //       crossAxisAlignment: CrossAxisAlignment.end,
        //       children: [
        //         Text(
        //           "\$200.00",
        //           style: styleW400S12.copyWith(
        //               color: index % 2 == 0 ? ColorRes.green3 : ColorRes.red4),
        //         ),
        //         Text(
        //           index % 2 == 0 ? "credit".tr : "debit".tr,
        //           style: styleW400S12.copyWith(
        //               color: index % 2 == 0 ? ColorRes.green3 : ColorRes.red4),
        //         ),
        //       ],
        //     ),
        //   ),
        // );
      },
    );
  }
}
