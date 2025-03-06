import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/support_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportBottomBar extends StatelessWidget {
  const SupportBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final SupportController controller = Get.find();
    return Container(
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(25),
        ),
        border: Border.all(
          color: ColorRes.white.withValues(alpha:0.14),
        ),
        boxShadow: [
          BoxShadow(
              offset: const Offset(0, -9),
              color: ColorRes.black.withValues(alpha:0.14),
              blurRadius: 47.1),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 18.27.ww,
        vertical: 26.ww,
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            SvgAsset(
              imagePath: AssetRes.chatIcon,
              height: 37.23.ww,
            ),

            /// Spacer
            SizedBox(width: 8.23.ww),

            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("chat_with_us".tr, style: styleW600S16),

                  /// Spacer
                  SizedBox(height: 2.ww),

                  Text(
                    "we_are_ready_to_answer_you".tr,
                    style: styleW400S13.copyWith(
                      color: ColorRes.black2.withValues(alpha:0.75),
                    ),
                  ),
                ],
              ),
            ),

            /// Spacer
            SizedBox(width: 8.23.ww),

            Container(
              width: 110.ww,
              height: 43,
              decoration: BoxDecoration(
                color: ColorRes.buttonColor,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: controller.onCreateNewTicketTap,
                  borderRadius: BorderRadius.circular(50),
                  child: Center(
                    child: Text(
                      "chat".tr,
                      style: styleW500S13.copyWith(
                        color: ColorRes.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
