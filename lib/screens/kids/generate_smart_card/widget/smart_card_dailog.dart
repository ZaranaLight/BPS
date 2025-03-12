import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../../utils/color_res.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/screens/kids/generate_smart_card/widget/generating_card_dialog.dart';

class GenerateSmartCardDialogBox extends StatelessWidget {
  const GenerateSmartCardDialogBox({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: GeneratingCardDialog.show,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: ColorRes.buttonColor.withValues(alpha: 0.3),
          border: Border.all(
            color: ColorRes.buttonColor,
          ),
        ),
        child: Text(
          "generate_smart_card".tr,
          style: styleW500S12.copyWith(
            color: ColorRes.buttonColor,
          ),
        ),
      ),
    );
  }
}

