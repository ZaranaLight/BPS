import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';

Future<void> openDeductBottomSheet(
    BuildContext context, KidsController controller) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorRes.white,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return const DeductFundBottomSheet();
    },
  );
}

class DeductFundBottomSheet extends StatelessWidget {
  const DeductFundBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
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
                        "deduct_funds".tr,
                        style: styleW600S16,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: const Icon(
                          Icons.close,
                        ),
                      )
                    ],
                  ),
                  Divider(height: 20.hh),
                  TextFormField(
                    controller: controller.deductAmt,
                    textAlign: TextAlign.center,
                    autofocus: true,
                    textAlignVertical: TextAlignVertical.center,
                    style: styleW600S48,
                    keyboardType: TextInputType.number,
                    onChanged: (v) {},
                    minLines: 1,
                    maxLines: 1,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: "Enter Amount",
                      hintStyle: styleW400S16,
                      fillColor: ColorRes.white,
                      filled: true,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.ww, vertical: 18.hh),
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                  SizedBox(
                    height: 50.hh,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.deductAmtList.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () => controller.deductAmtChange(index: index),
                          child: Container(
                            height: 36.hh,
                            width: 68.ww,
                            alignment: Alignment.center,
                            margin: const EdgeInsets.all(6),
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                              color: controller.deductAmtIndex == index
                                  ? ColorRes.buttonColor
                                  : ColorRes.grey16,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              controller.deductAmtList[index],
                              style: controller.deductAmtIndex == index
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
                    padding: EdgeInsets.symmetric(vertical: 15.hh),
                    child: CommonAppButton(
                      title: "deduct".tr.toUpperCase(),
                      onTap: () {},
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
