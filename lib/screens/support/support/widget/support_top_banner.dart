import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/support_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../common/widget/app_logo_widget.dart';

class SupportTopBanner extends StatelessWidget {
  const SupportTopBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final SupportController controller = Get.find();
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(30),
      ),
      child: Container(
        width: 100.w,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              ColorRes.buttonColor,
              ColorRes.lightGreen,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.hh),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// App logo
                  Padding(
                    padding: EdgeInsets.only(left: Constants.horizontalPadding),
                    child: const AppLogoWidget(logoColor: ColorRes.white,),
                  ),

                  /// Back Button
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: controller.onBackBtnTap,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Constants.horizontalPadding,
                          vertical: 21.ww,
                        ),
                        child: Text(
                          "back".tr,
                          style: styleW400S16.copyWith(
                            color: ColorRes.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 18.ww),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: Constants.horizontalPadding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "support".tr,
                            style: styleW600S20.copyWith(
                              color: ColorRes.white,
                            ),
                          ),

                          /// Spacer
                          SizedBox(height: 2.ww),

                          Text(
                            "get_help_sentence".tr,
                            style: styleW400S11.copyWith(
                              color: ColorRes.white,
                            ),
                          ),

                          /// Spacer
                          SizedBox(height: 10.ww),

                          Container(
                            decoration: BoxDecoration(
                              color: ColorRes.buttonColor,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: controller.onCreateNewTicketTap,
                                borderRadius: BorderRadius.circular(50),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 13.ww,
                                    horizontal: 17.5.ww,
                                  ),
                                  child: Text(
                                    "create_new_ticket".tr,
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
                  ),
                  SvgAsset(
                    imagePath: AssetRes.computerBoyImg,
                    height: 175.ww,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
