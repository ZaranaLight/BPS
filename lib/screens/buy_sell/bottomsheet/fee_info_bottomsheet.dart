import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeeInfoBottomsheet extends StatelessWidget {
  const FeeInfoBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        id: "fee_info_bottomsheet",
        init: BuySellController(),
        builder: (controller) {
          return Container(
            width: 100.w,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    height: 6.hh,
                    width: 64.ww,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: ColorRes.black2,
                    ),
                  ),
                ),
                SizedBox(height: 31.hh),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 48,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "card_fee".tr,
                        style: styleW600S16.copyWith(color: ColorRes.darkBlue3),
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: SizedBox(
                          height: 24.hh,
                          width: 24.hh,
                          child: Center(
                            child: SvgAsset(
                              imagePath: AssetRes.closeIcon,
                              height: 14.hh,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const Divider(
                  color: ColorRes.grey14,
                ),
                SizedBox(height: 31.hh),
                Text(
                  "card_details".tr,
                  style: styleW400S14.copyWith(color: ColorRes.black4),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 24,
                        width: 24,
                        child: Checkbox(
                          value: controller.didAgree,
                          onChanged: controller.onAgreeChanged,
                          activeColor: ColorRes.grey5,
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        child: Text(
                          "card_agree".tr,
                          style: styleW400S12.copyWith(color: ColorRes.grey4),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 31.hh),
                CommonAppButton(
                  onTap: controller.openTransactionSummary,
                  title: "continue".tr,
                  enabled: controller.didAgree,
                )
              ],
            ),
          );
        });
  }
}
