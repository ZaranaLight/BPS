import 'package:auto_size_text/auto_size_text.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/image_widgets.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/home/home_controller.dart';
import 'package:bps_mobile/screens/dashboard/home/widget/home_decorated_box.dart';
import 'package:bps_mobile/screens/pay/scan_pay_page.dart';
import 'package:bps_mobile/screens/receive/receive_page.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return GetBuilder<HomeController>(
      id: "home_screen",
      builder: (homeController) {
        return SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Space
              SizedBox(height: 10.hh),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const AppLogoWidget(),

                    /// profile img
                    InkWell(
                      onTap: homeController.onProfileTap,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CachedImage(
                            userData?.profileImage,
                            height: 50.ww,
                            width: 50.ww,
                            boarderRadius: 500,
                            fit: BoxFit.cover,
                            errorWidget: Image.asset(
                              AssetRes.userProfile,
                              height: 50.ww,
                              width: 50.ww,
                            ),
                          ),
                          Positioned(
                            right: 8,
                            child: Container(
                              height: 8.ww,
                              width: 8.ww,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: ColorRes.red),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 16.ww),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      /// total balance view
                      Container(
                        width: 100.w,
                        margin: EdgeInsets.only(top: 13.hh),
                        padding: EdgeInsets.symmetric(
                            vertical: 15.hh, horizontal: 37.ww),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                                color: ColorRes.black.withValues(alpha: 0.15),
                                offset: const Offset(0, 4),
                                blurRadius: 35)
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            DropdownSearch<String>(
                              items: (f, cs) => homeController.currencyList,
                              popupProps: PopupProps.menu(
                                disabledItemFn: (item) => item == 'Item 3',
                                fit: FlexFit.loose,
                                itemBuilder: (con, value, res1, isSelected) {
                                  bool isSelected =
                                      homeController.selectedCurrency == value;
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? ColorRes.buttonColor
                                              .withValues(alpha: 0.1)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 10,
                                    ),
                                    child: Text(
                                      value,
                                      style: styleW500S12.copyWith(
                                        color: isSelected
                                            ? ColorRes.buttonColor
                                            : ColorRes.grey7,
                                      ),
                                    ),
                                  );
                                },
                                listViewProps: ListViewProps(
                                  padding: EdgeInsets.all(8.ww),
                                ),
                                itemClickProps: ClickProps(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                menuProps: MenuProps(
                                  borderRadius: BorderRadius.circular(9),
                                  positionCallback:
                                      (RenderBox popupButtonObject,
                                          RenderBox overlay) {
                                    Offset first = popupButtonObject.size
                                        .bottomLeft(Offset.zero);
                                    first = Offset(first.dx, first.dy - 35);
                                    return RelativeRect.fromSize(
                                      Rect.fromPoints(
                                        popupButtonObject.localToGlobal(first,
                                            ancestor: overlay),
                                        popupButtonObject.localToGlobal(
                                            popupButtonObject.size
                                                .bottomRight(Offset.zero),
                                            ancestor: overlay),
                                      ),
                                      Size(overlay.size.width,
                                          overlay.size.height),
                                    );
                                  },
                                ),
                                containerBuilder: (con, child) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color: ColorRes.white,
                                      border:
                                          Border.all(color: ColorRes.grey12),
                                    ),
                                    child: child,
                                  );
                                },
                              ),
                              dropdownBuilder: (con, value) {
                                return Center(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(500),
                                      color: ColorRes.black
                                          .withValues(alpha: 0.14),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          value ?? "-",
                                          style: styleW600S13,
                                        ),
                                        const SizedBox(width: 9.11),
                                        const SvgAsset(
                                          imagePath: AssetRes.downArrowIcon2,
                                          height: 19.55,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              decoratorProps: const DropDownDecoratorProps(
                                  decoration: InputDecoration(
                                border: InputBorder.none,
                              )),
                              onChanged: homeController.onCurrencySelect,
                              selectedItem: homeController.selectedCurrency,
                            ),
                            Text("total_balance".tr, style: styleW400S14),
                            SizedBox(height: 5.hh),
                            AutoSizeText(
                              "\$ ${NumberFormat.currency(locale: "en_US", symbol: "").format(123456789.75)}",
                              // "\$ 456,788,89.09",
                              style: styleW600S32,
                              maxLines: 1,
                              minFontSize: 10,
                              maxFontSize: 32,
                            ),
                            SizedBox(height: 10.hh),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "+70%",
                                  style: styleW400S11.copyWith(
                                      color: ColorRes.green3),
                                ),
                                SizedBox(width: 10.hh),
                                Text(
                                  "-30%",
                                  style: styleW400S11.copyWith(
                                      color: ColorRes.red),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// Space
                      SizedBox(height: 11.hh),

                      Row(
                        children: [
                          HomeDecoratedCardView(
                            title: "sendPay".tr,
                            img: AssetRes.sendPayIcon,
                            onClicked: () {
                              Get.to(() => const ScanPayPage());
                            },
                          ),
                          SizedBox(width: 8.ww),
                          HomeDecoratedCardView(
                            title: "sell".tr,
                            img: AssetRes.sellIcon,
                            onClicked: () {},
                          ),
                          SizedBox(width: 8.ww),
                          HomeDecoratedCardView(
                            title: "deposit".tr,
                            img: AssetRes.depositIcon,
                            onClicked: () {
                              Get.to(() => const ReceivePage());
                            },
                          ),
                          SizedBox(width: 8.ww),
                          HomeDecoratedCardView(
                            title: "buy".tr,
                            img: AssetRes.buyIcon,
                            onClicked: () {},
                          ),
                        ],
                      ),

                      /// Space
                      SizedBox(height: 11.hh),
                      Image.asset(
                        AssetRes.referEarnImg,
                        height: 151.hh,
                      ),

                      /// Space
                      SizedBox(height: 11.hh),

                      Row(
                        children: [
                          Text(
                            "markets".tr,
                            style: styleW600S16,
                          ),
                        ],
                      ),

                      /// Space
                      SizedBox(height: 14.hh),

                      const _MarketList(),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class _MarketList extends StatelessWidget {
  const _MarketList();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 15,
      shrinkWrap: true,
      itemBuilder: (con, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 7.hh, top: 7.hh),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(right: 10.ww),
                padding: EdgeInsets.all(11.81.ww),
                decoration: BoxDecoration(
                    color: ColorRes.black,
                    borderRadius: BorderRadius.circular(15)),
                child: Image.asset(
                  AssetRes.bitcoinIcon,
                  height: 30.38.ww,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bitcoin",
                    style: styleW500S16,
                  ),
                  SizedBox(height: 5.hh),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "BTC",
                        style: styleW300S13.copyWith(
                          color: ColorRes.black2.withValues(alpha: 0.5),
                        ),
                      ),
                      Text(
                        "+70%",
                        style: styleW600S13.copyWith(color: ColorRes.green5),
                      ),
                    ],
                  )
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "\$ ${NumberFormat.currency(locale: "en_US", symbol: "").format(123456789.75)}",
                    style: styleW500S16,
                  ),
                  Text(
                    "\$ ${NumberFormat.currency(locale: "en_US", symbol: "").format(123456789.75)}",
                    style: styleW300S13.copyWith(
                      color: ColorRes.black2.withValues(alpha: 0.5),
                    ),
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
