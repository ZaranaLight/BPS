import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_drop_down.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/help_support/help_support_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HelpSupportController());
    return Scaffold(
      body: GetBuilder<HelpSupportController>(
        id: "help_support",
        builder: (controller) {
          return StackedLoader(
            loading: controller.loader,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  topBar(controller),
                  form(controller),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Constants.horizontalPadding,
            vertical: 5.hh,
          ),
          child: CommonAppButton(
            title: "submit".tr,
            height: 61,
            onTap: controller.onSubmitTap,
          ),
        ),
      ),
    );
  }

  Widget topBar(HelpSupportController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// Title
        Padding(
          padding: EdgeInsets.only(left: Constants.horizontalPadding),
          child: Text("help_n_support".tr, style: styleW600S24),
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
                  color: ColorRes.black2,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget form(HelpSupportController controller) {
    return Expanded(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: Constants.horizontalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Spacer
            SizedBox(height: 23.hh),

            Text("send_your_queries".tr, style: styleW600S24),

            Text(
              "send_your_queries_sentence".tr,
              style: styleW400S14.copyWith(
                color: ColorRes.black2.withValues(alpha: 0.72),
              ),
            ),

            /// Spacer
            SizedBox(height: 13.hh),

            AppDropDown<String>(
              value: controller.selectedRequestType,
              onChanged: controller.onRequestTypeChange,
              hintText: "-",
              header: "request_type".tr,
              errorText: controller.requestTypeError,
              items: controller.requestTypeList,
              itemAsString: (e) => "$e".tr,
            ),

            /// Spacer
            SizedBox(height: 13.hh),

            AppDropDown<String>(
              value: controller.selectedPriorityStatus,
              onChanged: controller.onPriorityStatusChange,
              hintText: "-",
              header: "priority_status".tr,
              errorText: controller.priorityStatusError,
              items: controller.priorityStatusList,
              itemAsString: (e) => e,
            ),

            /// Spacer
            SizedBox(height: 13.hh),

            AppTextField(
              controller: controller.queryController,
              header: "enter_query".tr,
              isMultiline: true,
              minLines: 5,
              hintText: "-",
              maxLength: 400,
              errorText: controller.queryTextError,
            ),
          ],
        ),
      ),
    );
  }
}
