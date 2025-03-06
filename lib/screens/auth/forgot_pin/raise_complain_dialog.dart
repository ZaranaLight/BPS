import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/auth/forgot_pin/forgot_pin_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RaiseComplainDialog extends StatelessWidget {
  const RaiseComplainDialog({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgotPinController());
    return GetBuilder<ForgotPinController>(
      id: "raise_complain",
      builder: (forgetController){
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: SizedBox(width: 16.ww),
                  ),

                  /// Space
                  SizedBox(width: 10.ww),

                  /// Text
                  Expanded(
                    child: Center(
                      child: Text(
                        "raise_complaint".tr,
                        style: styleW600S20,
                      ),
                    ),
                  ),

                  /// Space
                  SizedBox(width: 10.ww),

                  /// back button
                  Material(
                    color: Colors.transparent,
                    child: IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: SvgAsset(
                        imagePath: AssetRes.closeIcon,
                        height: 16.ww,
                      ),
                    ),
                  ),
                ],
              ),

              /// Space
              SizedBox(height: 9.14.hh),


              Text(
                "this_complain_will_redirect_to_admin".tr,
                textAlign: TextAlign.center,
                style: styleW400S14.copyWith(
                  fontSize: 15,
                  color: ColorRes.black2.withValues(alpha:0.70),
                ),
              ),

              /// Space
              SizedBox(height: 20.71.hh),

              AppTextField(
                controller: forgetController.emailController,
                textInputType: TextInputType.emailAddress,
                header: "email_address".tr,
                errorText: forgetController.emailAddressError,
                hintText: "enter_your_email".tr,
                readOnly: true,
              ),

              /// Space
              SizedBox(height: 20.71.hh),

              AppTextField(
                controller: forgetController.messageController,
                header: "enter_your_issues".tr,
                errorText: forgetController.messageError,
                hintText: "type_here".tr,
                isMultiline: true,
                minLines: 4,
              ),

              /// Space
              SizedBox(height: 20.71.hh),

              CommonAppButton(
                title: "okay".tr,
                onTap: forgetController.sendBtn,
              )
            ],
          ),
        );
      },
    );
  }
}
