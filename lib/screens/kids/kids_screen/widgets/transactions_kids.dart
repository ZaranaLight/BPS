import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';

class KidsTransactions extends StatelessWidget {
  const KidsTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return ListView.separated(
          itemCount: 10,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => const Divider(),
          itemBuilder: (context, index) {
            return ListTile(
              contentPadding: EdgeInsets.zero,
              horizontalTitleGap: 0,
              leading: SvgAsset(
                imagePath: index % 2 == 0 ? AssetRes.credit : AssetRes.debit,
              ),
              title: Text(
                index % 2 == 0 ? "topUP".tr : "deduct_funds".tr,
                style: styleW500S14,
              ),
              subtitle: Text(
                "11/29/2023, 3:30PM",
                style: styleW400S11.copyWith(
                  color: ColorRes.grey9,
                ),
              ),
              trailing: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "\$200.00",
                      style: styleW400S12.copyWith(
                        color: index % 2 == 0 ? ColorRes.green3 : ColorRes.red4,
                      ),
                    ),
                    Text(
                      index % 2 == 0 ? "credit".tr : "debit".tr,
                      style: styleW600S12.copyWith(
                        color: index % 2 == 0 ? ColorRes.green3 : ColorRes.red4,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
