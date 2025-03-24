import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';

class CoinBalancesListView extends StatelessWidget {
  const CoinBalancesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: ColorRes.grey8,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: ColorRes.grey14,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SvgAsset(
                  imagePath: AssetRes.eth,
                ),
                10.ww.spaceHorizontal,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "ETH",
                      style: styleW600S16,
                    ),  
                    Text(
                      "ETH",
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha: 0.5),
                      ),
                    ),
                    Text(
                      "Today’s PNL",
                      style: styleW400S14.copyWith(
                        color: ColorRes.black2.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "0.00000008",
                        style: styleW600S16,
                      ),
                      Text(
                        "\$ 0.00004494",
                        style: styleW400S14.copyWith(
                          color: ColorRes.black2.withValues(alpha: 0.5),
                        ),
                      ),
                      Text(
                        "+\$ 0(-0.38%)",
                        style: styleW400S14.copyWith(
                          color: ColorRes.black2.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
