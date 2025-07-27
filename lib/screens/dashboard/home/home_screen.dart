import 'package:auto_size_text/auto_size_text.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/appbar_widget.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/image_widgets.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/home/home_controller.dart';
import 'package:bps_mobile/screens/dashboard/home/widget/home_decorated_box.dart';
import 'package:bps_mobile/screens/pay/scan_pay_page.dart';
import 'package:bps_mobile/screens/receive/receive_page.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/global_data.dart';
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
        return AppRefreshIndicator(
          onRefresh: () async {
            homeController.getTotalWalletBalance();
          },
          child: SafeArea(
            bottom: false,
            child: StackedLoader(
              loading: homeController.loader,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Space
                  SizedBox(height: 10.hh),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.ww),
                    child: const AppBarWidget(isProfileShow: true),
                  ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 16.ww),
                  //   child: const Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       // AppBarWidget( isProfileShow: true)
                  //
                  //       // const AppLogoWidget(),
                  //
                  //       /// profile img
                  //       // InkWell(
                  //       //   onTap: homeController.onProfileTap,
                  //       //   child: Stack(
                  //       //     clipBehavior: Clip.none,
                  //       //     children: [
                  //       //       CachedImage(
                  //       //         userData?.profileImage,
                  //       //         height: 50.ww,
                  //       //         width: 50.ww,
                  //       //         boarderRadius: 500,
                  //       //         fit: BoxFit.cover,
                  //       //         errorWidget: Image.asset(
                  //       //           AssetRes.userProfile,
                  //       //           height: 50.ww,
                  //       //           width: 50.ww,
                  //       //         ),
                  //       //       ),
                  //       //       Positioned(
                  //       //         right: 8,
                  //       //         child: Container(
                  //       //           height: 8.ww,
                  //       //           width: 8.ww,
                  //       //           decoration: const BoxDecoration(
                  //       //               shape: BoxShape.circle, color: ColorRes.red),
                  //       //         ),
                  //       //       )
                  //       //     ],
                  //       //   ),
                  //       // ),
                  //     ],
                  //   ),
                  // ),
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
                                    color:
                                        ColorRes.black.withValues(alpha: 0.15),
                                    offset: const Offset(0, 4),
                                    blurRadius: 35)
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                dropDown(controller: homeController),
                                23.hh.spaceVertical,
                                Text("total_balance".tr, style: styleW400S14),
                                SizedBox(height: 5.hh),
                                AutoSizeText(
                                  "\$ ${GlobalData.totalWalletBalance}",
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
            ),
          ),
        );
      },
    );
  }

  Widget dropDown({
    required HomeController controller,
  }) {
    return DropdownSearch<String>(
      clickProps: ClickProps(
        borderRadius: BorderRadius.circular(20),
      ),
      mode: Mode.custom,
      items: (f, cs) => controller.currencyList,
      popupProps: PopupProps.menu(
        menuProps: const MenuProps(align: MenuAlign.bottomCenter),
        constraints: const BoxConstraints(minWidth: 128),
        fit: FlexFit.loose,
        itemBuilder: (context, item, isDisabled, isSelected) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            item,
            style: styleW500S16,
          ),
        ),
      ),
      dropdownBuilder: (ctx, selectedItem) {
        return Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(500),
              color: ColorRes.black.withValues(alpha: 0.14),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedItem ?? controller.currencyList[0],
                  style: styleW600S13,
                ),
                const SizedBox(width: 9.11),
                const SvgAsset(
                  imagePath: AssetRes.downArrowIcon2,
                ),
              ],
            ),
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
