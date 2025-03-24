import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectNetworkBottomsheet extends StatelessWidget {
  const SelectNetworkBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: SafeArea(
        top: false,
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
            Center(
              child: Text(
                "choose_network".tr,
                style: styleW600S24.copyWith(color: ColorRes.darkBlue3),
              ),
            ),
            SizedBox(height: 31.hh),
            const _Tile(
              title: "BTC(SegWit)",
              subTitle: "1 block confirmation/s\nMin. deposit>0.00000002 BTC",
            ),
            SizedBox(height: 31.hh),
            const _Tile(
              title: "Bitcoin",
              subTitle: "1 block confirmation/s\nMin. deposit>0.00000002 BTC",
            ),
            SizedBox(height: 31.hh),
            const _Tile(
              title: "Lightning network",
              subTitle: "1 block confirmation/s\nMin. deposit>0.00000002 BTC",
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final String title;
  final String subTitle;

  const _Tile({required this.title, required this.subTitle});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorRes.grey8,
        border: Border.all(color: ColorRes.grey14),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: styleW600S16,
              ),
            ],
          ),
          Text(
            subTitle,
            style: styleW400S13.copyWith(
              color: ColorRes.black2.withValues(alpha:.47),
            ),
          ),
        ],
      ),
    );
  }
}
