import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/buy_sell/buy_sell_controller.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/global_data.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LimitBottomsheet extends StatelessWidget {
  TradeCoinData? coinData;
  LimitBottomsheet({super.key, this.coinData});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      id: "limit_bottomsheet",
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
              SizedBox(height: 24.hh),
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
                    "${coinData?.baseCurrencySlug} (${coinData?.baseCurrencyShortName}) / ${coinData?.quoteCurrencySlug} (${coinData?.quoteCurrencyShortName})",
                    style: styleW600S16.copyWith(color: ColorRes.darkBlue3),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: SizedBox(
                      height: 24,
                      width: 24,
                      child: Center(
                        child: SvgAsset(
                          imagePath: AssetRes.closeIcon,
                          height: 14.hh,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(
                color: ColorRes.grey14,
                thickness: 1,
              ),
              // SizedBox(height: 24.hh),
              // DropdownButtonHideUnderline(
              //   child: DropdownButton2<BuyType>(
              //     items: BuyType.values
              //         .map((e) => DropdownMenuItem<BuyType>(
              //               value: e,
              //               child: Text(e.value),
              //             ))
              //         .toList(),
              //     onChanged: controller.onBuyTypeChanged,
              //     menuItemStyleData: const MenuItemStyleData(height: 32),
              //     buttonStyleData: ButtonStyleData(
              //       height: 32,
              //       decoration: BoxDecoration(
              //           color: ColorRes.lightGrey,
              //           borderRadius: BorderRadius.circular(4),
              //           border: Border.all(color: ColorRes.grey14)),
              //     ),
              //     isExpanded: true,
              //     value: controller.selectedBuyType,
              //     style: styleW400S12.copyWith(color: ColorRes.buttonColor),
              //     iconStyleData: const IconStyleData(
              //       icon: Padding(
              //         padding: EdgeInsets.only(right: 12),
              //         child: SvgAsset(imagePath: AssetRes.arrowDownIcon),
              //       ),
              //     ),
              //   ),
              // ),
              // if (controller.selectedBuyType == BuyType.stopLimit ||
              //     controller.selectedBuyType == BuyType.stopMarket) ...[
              //   SizedBox(height: 20.hh),
              //   Text(
              //     "Trigger",
              //     style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
              //   ),
              //   Container(
              //     padding: const EdgeInsets.symmetric(horizontal: 12),
              //     height: 32,
              //     decoration: BoxDecoration(
              //         color: ColorRes.lightGrey,
              //         borderRadius: BorderRadius.circular(4),
              //         border: Border.all(color: ColorRes.grey14)),
              //     child: Row(
              //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //       children: [
              //         InkWell(
              //           onTap: controller.triggerDecrement,
              //           child: const SvgAsset(imagePath: AssetRes.removeIcon),
              //         ),
              //         Text(
              //           "${controller.trigger} USDT",
              //           style: styleW400S16.copyWith(color: ColorRes.grey9),
              //         ),
              //         InkWell(
              //           onTap: controller.triggerIncrement,
              //           child: const SvgAsset(imagePath: AssetRes.addIcon),
              //         ),
              //       ],
              //     ),
              //   ),
              // ],
              if (controller.selectedBuyType == BuyType.limit) ...[
                SizedBox(height: 20.hh),
                Text(
                  "Price",
                  style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 32,
                  decoration: BoxDecoration(
                      color: ColorRes.lightGrey,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: ColorRes.grey14)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: controller.priceDecrement,
                        child: const SvgAsset(imagePath: AssetRes.removeIcon),
                      ),
                      Text(
                        "${controller.price} USDT",
                        style: styleW400S16.copyWith(color: ColorRes.grey9),
                      ),
                      InkWell(
                        onTap: controller.priceIncrement,
                        child: const SvgAsset(imagePath: AssetRes.addIcon),
                      ),
                    ],
                  ),
                ),
              ],
              if (controller.selectedBuyType == BuyType.stopLimit) ...[
                SizedBox(height: 20.hh),
                Text(
                  "Limit",
                  style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 32,
                  decoration: BoxDecoration(
                      color: ColorRes.lightGrey,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: ColorRes.grey14)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: controller.limitDecrement,
                        child: const SvgAsset(imagePath: AssetRes.removeIcon),
                      ),
                      Text(
                        "${controller.limit} USDT",
                        style: styleW400S16.copyWith(color: ColorRes.grey9),
                      ),
                      InkWell(
                        onTap: controller.limitIncrement,
                        child: const SvgAsset(imagePath: AssetRes.addIcon),
                      ),
                    ],
                  ),
                ),
              ],
              if (controller.selectedBuyType == BuyType.market) ...[
                SizedBox(height: 20.hh),
                Text(
                  "Market price",
                  style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  height: 32,
                  decoration: BoxDecoration(
                      color: ColorRes.grey16,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: ColorRes.grey17)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Market price",
                        style: styleW400S12.copyWith(color: ColorRes.grey18),
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: 20.hh),
              Text(
                "Quantity",
                style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 32,
                decoration: BoxDecoration(
                    color: ColorRes.lightGrey,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: ColorRes.grey14)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: controller.quantityDecrement,
                      child: const SvgAsset(imagePath: AssetRes.removeIcon),
                    ),
                    Text(
                      "${controller.quantity} BTC",
                      style: styleW400S16.copyWith(color: ColorRes.grey9),
                    ),
                    InkWell(
                      onTap: controller.quantityIncrement,
                      child: const SvgAsset(imagePath: AssetRes.addIcon),
                    ),
                  ],
                ),
              ),
              // if (controller.selectedBuyType == BuyType.limit ||
              //     controller.selectedBuyType == BuyType.stopLimit) ...[
              //   SizedBox(height: 20.hh),
              //   Text(
              //     "Order type",
              //     style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
              //   ),
              //   DropdownButtonHideUnderline(
              //     child: DropdownButton2<OrderType>(
              //       items: OrderType.values
              //           .map((e) => DropdownMenuItem<OrderType>(
              //                 value: e,
              //                 child: Text(e.value),
              //               ))
              //           .toList(),
              //       onChanged: controller.onOrderTypeChanged,
              //       menuItemStyleData: const MenuItemStyleData(height: 32),
              //       buttonStyleData: ButtonStyleData(
              //         height: 32,
              //         decoration: BoxDecoration(
              //             color: ColorRes.lightGrey,
              //             borderRadius: BorderRadius.circular(4),
              //             border: Border.all(color: ColorRes.grey14)),
              //       ),
              //       isExpanded: true,
              //       value: controller.selectedOrderType,
              //       style: styleW400S12.copyWith(color: ColorRes.buttonColor),
              //       iconStyleData: const IconStyleData(
              //         icon: Padding(
              //           padding: EdgeInsets.only(right: 12),
              //           child: SvgAsset(imagePath: AssetRes.arrowDownIcon),
              //         ),
              //       ),
              //     ),
              //   ),
              // ],
              SizedBox(height: 20.hh),
              Text(
                "Order value",
                style: styleW600S12.copyWith(color: ColorRes.darkBlue3),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 32,
                decoration: BoxDecoration(
                    color: ColorRes.lightGrey,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: ColorRes.grey14)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${controller.orderValue}",
                      style: styleW400S16.copyWith(color: ColorRes.grey9),
                    ),
                    Text(
                      "USDT",
                      style: styleW400S16.copyWith(color: ColorRes.grey9),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.hh),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 40,
                decoration: BoxDecoration(
                  color: ColorRes.grey15,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Text(
                      "${"available_balance".tr}:  ",
                      style: styleW400S16.copyWith(color: ColorRes.buttonColor),
                    ),
                    Text(
                      "${GlobalData.totalWalletBalance} USDT",
                      style: styleW400S16.copyWith(color: ColorRes.buttonColor),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.info_outline,
                      size: 13,
                      color: ColorRes.grey3,
                    )
                  ],
                ),
              ),
              SizedBox(height: 24.hh),
              CommonAppButton(
                onTap: controller.clickedOnQuickButton,
                icon: const SvgAsset(imagePath: AssetRes.boltIcon),
                title:
                    "${"quick".tr} ${controller.isBuying ? "buy".tr : "sell".tr}",
              )
            ],
          ),
        );
      },
    );
  }
}
