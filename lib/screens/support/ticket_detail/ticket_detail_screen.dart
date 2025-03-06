import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/screens/support/support_chat/widget/chat_item.dart';
import 'package:bps_mobile/screens/support/ticket_detail/ticket_detail_controller.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TicketDetailScreen extends StatelessWidget {
  final TicketData? model;
  const TicketDetailScreen({super.key, this.model,});

  @override
  Widget build(BuildContext context) {
    Get.put(TicketDetailController());
    return Scaffold(
      body: GetBuilder<TicketDetailController>(
        id: "loader",
        builder: (controller) {
          return StackedLoader(
            loading: controller.loader,
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  topBar(controller),
                  details(controller),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget topBar(TicketDetailController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// Title
        Padding(
          padding: EdgeInsets.only(left: Constants.horizontalPadding),
          child: Text("${"ticket_id".tr}: #${model?.id ?? ""}", style: styleW600S16),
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

  Widget details(TicketDetailController controller) {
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

            Builder(
              builder: (context) {
                const Color color =  ColorRes.green2;
                final Color bgColor = ColorRes.green2.withValues(alpha:0.10);
                return Container(
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(500),
                    border: Border.all(color: color, width: 1),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 11.72.ww,
                    vertical: 5.86.ww,
                  ),
                  child: Text(
                    model?.status?.capitalize ?? "",
                    style: styleW400S14.copyWith(color: color),
                  ),
                );
              },
            ),

            /// Spacer
            SizedBox(height: 14.hh),

            Text(model?.message  ?? '', style: styleW600S18),

            /// Spacer
            SizedBox(height: 13.hh),

            ListView.builder(
              itemCount: model?.data?.length ?? 0,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ChatItem(
                    model: model!.data![index],
                    showDateBadge: false,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
