import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';

Future<void> openTopUpBottomSheet(
    BuildContext context, KidsController controller) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorRes.white,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return const TopupBottomSheet();
    },
  );
}

class TopupBottomSheet extends StatelessWidget {
  const TopupBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    height: 6,
                    width: 64,
                    decoration: BoxDecoration(
                      color: ColorRes.buttonColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  30.hh.spaceVertical,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "topUP".tr,
                        style: styleW600S16,
                      ),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: const Icon(
                          Icons.close,
                        ),
                      )
                    ],
                  ),
                  const Divider(height: 24),
                  Container(
                    padding: const EdgeInsets.all(15),
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: ColorRes.lightBlue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "current_balance".tr,
                          style: styleW600S15,
                        ),
                        5.hh.spaceVertical,
                        Text(
                          "\$278,373,930.98",
                          style: styleW400S13,
                        ),
                      ],
                    ),
                  ),
                  TextField(
                    controller: controller.topUpAmt,
                    textAlign: TextAlign.center,
                    autofocus: true,
                    style: styleW600S48,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter Amount",
                      hintStyle: styleW400S16,
                      fillColor: ColorRes.white,
                      filled: true,
                      border: InputBorder.none,
                    ),
                  ),
                  5.hh.spaceVertical,
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.topUpAmtList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => controller.topUpAmtChange(index: index),
                          child: Container(
                            height: 36.hh,
                            width: 68.ww,
                            alignment: Alignment.center,
                            margin: const EdgeInsets.all(6),
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                              color: controller.topUpAmtIndex == index
                                  ? ColorRes.buttonColor
                                  : ColorRes.grey16,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              controller.topUpAmtList[index],
                              style: controller.topUpAmtIndex == index
                                  ? styleW600S15.copyWith(
                                      color: ColorRes.white,
                                    )
                                  : styleW600S15,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  35.hh.spaceVertical,
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: CommonAppButton(
                      title: "topUP".tr.toUpperCase(),
                      onTap: () async {
                        Get.back();
                        await Get.dialog(
                          BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
                            child: Dialog(
                              insetPadding:
                                  EdgeInsets.symmetric(horizontal: 20.ww),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(21),
                              ),
                              child: Container(
                                width: 100.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(21),
                                  color: ColorRes.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorRes.black
                                          .withValues(alpha: 0.35),
                                      offset: const Offset(0, 3.57),
                                      blurRadius: 17,
                                    ),
                                  ],
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 18.ww,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    /// Space
                                    31.hh.spaceVertical,

                                    /// Title
                                    const SvgAsset(
                                      imagePath: AssetRes.succesfullTick,
                                    ),

                                    /// Content Text
                                    Text(
                                      "Successful!",
                                      style: styleW500S32.copyWith(
                                        color: ColorRes.buttonColor,
                                      ),
                                    ),

                                    Text(
                                      "your_top-up_of_\$300_has_been_successful"
                                          .tr,
                                      style: styleW400S14.copyWith(
                                        color: ColorRes.grey6,
                                      ),
                                    ),

                                    /// Space
                                    21.hh.spaceVertical,

                                    Row(
                                      children: [
                                        Expanded(
                                          child: CommonAppButton(
                                            height: 47,
                                            title: "Done!".tr,
                                            padding: EdgeInsets.zero,
                                            bgColor: ColorRes.buttonColor,
                                            onTap: () {
                                              Get.back();
                                            },
                                          ),
                                        ),
                                      ],
                                    ),

                                    /// Space
                                    30.hh.spaceVertical,
                                  ],
                                ),
                              ),
                            ),
                          ),
                          barrierColor: ColorRes.black3.withValues(alpha: 0.29),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
