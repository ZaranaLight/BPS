import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionSummaryBottomsheet extends StatelessWidget {
  const TransactionSummaryBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: "transaction_summary_bottomsheet",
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
              SizedBox(height: 17.hh),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "transaction_summary".tr,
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
              SizedBox(
                height: 17.hh,
              ),
              Container(
                decoration: BoxDecoration(
                  color: ColorRes.lightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 50.ww,
                          height: 30.hh,
                          child: const Stack(
                            children: [
                              Positioned(
                                left: 20,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.red,
                                ),
                              ),
                              Positioned(
                                left: 0,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 8.ww,
                        ),
                        Text(
                          "Solana (SOL) / Theter (USDT)",
                          style:
                              styleW600S16.copyWith(color: ColorRes.darkBlue3),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 12.hh,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "0.00017168 BTC",
                              style: styleW600S16.copyWith(
                                  color: ColorRes.darkBlue3),
                            ),
                            Text(
                              "at \$587,787.012",
                              style:
                                  styleW400S12.copyWith(color: ColorRes.grey9),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: ColorRes.buttonColor.withValues(alpha:.23),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                controller.selectedBuyType.value,
                                style: styleW500S12.copyWith(
                                    color: ColorRes.buttonColor),
                              ),
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: controller.isBuying
                                    ? ColorRes.lightGreen2
                                    : ColorRes.red3.withValues(alpha: .20),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                controller.isBuying ? "Buy" : "Sell",
                                style: styleW500S12.copyWith(
                                  color: controller.isBuying
                                      ? ColorRes.darkGreen2
                                      : ColorRes.red3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(color: ColorRes.grey14, height: 0),
                    const SizedBox(height: 12),
                    const BuildTile(title: "Amount", value: "9.28 USDT"),
                    const SizedBox(height: 12),
                    const BuildTile(title: "Fee", value: "~ 0.78 USDT"),
                    const SizedBox(height: 12),
                    const BuildTile(
                        title: "Date & time", value: "03:28 | 11/29/2023"),
                    const SizedBox(height: 12),
                    const Divider(color: ColorRes.grey14, height: 0),
                    const SizedBox(height: 12),
                    if (controller.selectedBuyType == BuyType.limit) ...[
                      const BuildTile(title: "Price", value: "61424 USDT"),
                      const SizedBox(height: 12),
                    ],
                    if (controller.selectedBuyType == BuyType.market) ...[
                      const BuildTile(
                          title: "Market price", value: "61424 USDT"),
                      const SizedBox(height: 12),
                    ],
                    if (controller.selectedBuyType == BuyType.stopLimit ||
                        controller.selectedBuyType == BuyType.stopMarket) ...[
                      const BuildTile(title: "Trigger", value: "61424 USDT"),
                      const SizedBox(height: 12),
                    ],
                    if (controller.selectedBuyType == BuyType.stopLimit) ...[
                      const BuildTile(title: "Limit", value: "61424 USDT"),
                      const SizedBox(height: 12),
                    ],
                    const BuildTile(title: "Quantity", value: "0.000123 BTC"),
                    const SizedBox(height: 12),
                    if (controller.selectedBuyType == BuyType.limit ||
                        controller.selectedBuyType == BuyType.stopLimit) ...[
                      const BuildTile(title: "Order type", value: "GTC"),
                      const SizedBox(height: 12),
                    ],
                    const Divider(color: ColorRes.grey14, height: 0),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ColorRes.lightBlue3,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Total 1.149 USDT",
                            style:
                                styleW600S12.copyWith(color: ColorRes.darkBlue),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 17.hh,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CommonAppButton(
                    title: "cancel".tr,
                    height: 40.hh,
                    width: 153.ww,
                    padding: EdgeInsets.zero,
                    bgColor: ColorRes.lightBlue2,
                    style: styleW500S14.copyWith(color: ColorRes.buttonColor),
                    onTap: () {
                      Get.back();
                    },
                  ),
                  CommonAppButton(
                    title:
                        "${"confirm".tr} ${controller.isBuying ? "buy".tr : "sell".tr}",
                    height: 40.hh,
                    width: 153.ww,
                    padding: EdgeInsets.zero,
                    bgColor: ColorRes.buttonColor,
                    style: styleW500S14.copyWith(color: ColorRes.lightBlue2),
                    // onTap: controller.onTransactionSuccess,
                    onTap: controller.onQuickBuySuccess,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class BuildTile extends StatelessWidget {
  final String title;
  final String value;

  const BuildTile({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: styleW400S12.copyWith(color: ColorRes.grey9),
        ),
        Text(
          value,
          style: styleW600S12.copyWith(color: ColorRes.grey9),
        ),
      ],
    );
  }
}
