import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/kids/kids_screen/kids_controller.dart';

class SmartCardCarousel extends StatelessWidget {
  const SmartCardCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<KidsController>(
      id: 'kids',
      builder: (controller) {
        return CarouselSlider(
          items: controller.carouselImages.map(
            (imagePath) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.only(
                    left: 23, bottom: 10, right: 15, top: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(
                      imagePath['img'],
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SvgAsset(
                          imagePath: AssetRes.bpsLogo,
                        ),
                        dropDown(controller: controller)
                      ],
                    ),
                    10.hh.spaceVertical,
                    Text(
                      "total_balance".tr,
                      style: styleW400S14.copyWith(
                        color: ColorRes.white,
                      ),
                    ),
                    Text(
                      imagePath['bal'],
                      style: styleW600S32.copyWith(
                        color: ColorRes.white,
                      ),
                    ),
                    15.hh.spaceVertical,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "card_holder_name".tr,
                              style: styleW300S13.copyWith(
                                color: ColorRes.grey12,
                              ),
                            ),
                            Text(
                              imagePath['holderName'],
                              style: styleW600S12.copyWith(
                                color: ColorRes.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Expired date".tr,
                              style: styleW300S13.copyWith(
                                color: ColorRes.grey12,
                              ),
                            ),
                            Text(
                              imagePath['exD'],
                              style: styleW600S12.copyWith(
                                color: ColorRes.white,
                              ),
                            ),
                          ],
                        ),
                        const SvgAsset(
                          imagePath: AssetRes.masterCard,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ).toList(),
          carouselController: controller.carouselController,
          options: CarouselOptions(
            height: 220,
            autoPlay: false,
            enlargeCenterPage: false,
            viewportFraction: 0.9,
            aspectRatio: 2.0,
            initialPage: 0,
            onPageChanged: (index, reason) =>
                controller.onPageChanged(index: index),
          ),
        );
      },
    );
  }

  Widget dropDown({
    required KidsController controller,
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
              vertical: 4,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedItem ?? controller.currencyList[0],
                  style: styleW600S13.copyWith(
                    color: ColorRes.white,
                  ),
                ),
                const SizedBox(width: 9.11),
                const SvgAsset(
                  imagePath: AssetRes.downArrowIcon2,
                  height: 19.55,
                  color: ColorRes.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
