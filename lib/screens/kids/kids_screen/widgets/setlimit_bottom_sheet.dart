import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

Future<void> openSetLimitBottomSheet(
    BuildContext context, KidsController controller) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: ColorRes.white,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return const SetlimitBottomSheet();
    },
  );
}

class SetlimitBottomSheet extends StatelessWidget {
  const SetlimitBottomSheet({super.key});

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
                        "set_spending_limit".tr,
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
                  TextField(
                    controller: controller.setLimit,
                    textAlign: TextAlign.center,
                    autofocus: true,
                    textAlignVertical: TextAlignVertical.center,
                    style: styleW600S48,
                    keyboardType: TextInputType.number,
                    onChanged: (v) {
                    
                      if (int.parse(v.toString().replaceAll("\$", "")) <=
                          1000) {
                        controller.setLimitWithText(
                            int.parse(v.toString().replaceAll("\$", "")));
                      }
                    },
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
                  SfSlider(
                    min: 0,
                    max: 1000,
                    value: controller.spendingLimit.toDouble(),
                    interval: 250,
                    showLabels: true,
                    showTicks: true,
                    enableTooltip: true,
                    stepSize: 1,
                    onChanged: (value) {
                      controller.setSpendingLimit(value.toInt());
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.hh),
                    child: CommonAppButton(
                      title: "set_limit".tr.toUpperCase(),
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
