import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/support_controller.dart';
import 'package:bps_mobile/screens/support/support/widget/support_bottom_bar.dart';
import 'package:bps_mobile/screens/support/support/widget/support_top_banner.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SupportController());
    return Scaffold(
      bottomNavigationBar: const SupportBottomBar(),
      body: GetBuilder<SupportController>(
        id: 'support_screen',
        builder: (supportController) {
          return StackedLoader(
            loading: supportController.loader,
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  const SupportTopBanner(),

                  /// Spacer
                  SizedBox(height: 16.hh),

                  ticketsList(supportController),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget ticketsList(SupportController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Constants.horizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "all_tickets".tr,
            style: styleW500S16,
          ),
          (controller.supportTicketModel?.data?.data?.isEmpty ?? true)
              ? Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 80.hh),
                    child: Text(
                      "No data founded",
                      style: styleW600S24.copyWith(
                        color: ColorRes.grey5,
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount:
                      (controller.supportTicketModel?.data?.data?.length ?? 0) +
                          1,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (con, index) {
                    return Container(
                      width: 100.w,
                      height: 0.5,
                      color: ColorRes.grey4,
                    );
                  },
                  itemBuilder: (con, index) {
                    final ticketList =
                        controller.supportTicketModel?.data?.data ?? [];
                    int currentPage = int.tryParse(controller.supportTicketModel
                                ?.data?.paginator?.currentPage ??
                            "") ??
                        0;
                    if (index == ticketList.length) {
                      if (currentPage >=
                          (controller.supportTicketModel?.data?.paginator
                                  ?.pageCount ??
                              0)) {
                        return const SizedBox();
                      } else {
                        controller.getAllTicketsFunction();
                        return SizedBox(
                          width: 100.ww,
                          height: 100,
                          child: const SmallLoader(),
                        );
                      }
                    }
                    return (ticketList.isEmpty ||
                            controller.supportTicketModel == null)
                        ? const Center(
                            child: Text("No Data Found"),
                          )
                        : InkWell(
                            onTap: () => controller.onTicketTap(
                                status: ticketList[index].status ?? "",
                                id: ticketList[index].id.toString(),
                                model: ticketList[index]),
                            child: Padding(
                              padding:
                                  EdgeInsets.only(top: 19.ww, bottom: 10.ww),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: 40,
                                    width: 40,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorRes.green2,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "JW",
                                        style: styleW600S15.copyWith(
                                          color: ColorRes.white,
                                        ),
                                      ),
                                    ),
                                  ),

                                  /// Spacer
                                  SizedBox(width: 11.33.ww),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(ticketList[index].message ?? "",
                                            style: styleW600S16),
                                        Row(
                                          children: [
                                            Text(
                                              "ticket_id".tr,
                                              style: styleW400S12.copyWith(
                                                color: ColorRes.grey5,
                                              ),
                                            ),
                                            SizedBox(width: 5.ww),
                                            Text(
                                              ticketList[index]
                                                      .data
                                                      ?.last
                                                      .message ??
                                                  "",
                                              // "Ticket ID: #BPS-1234567-HS",
                                              style: styleW400S12.copyWith(
                                                color: ColorRes.grey5,
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// Spacer
                                        SizedBox(height: 8.ww),

                                        Builder(
                                          builder: (context) {
                                            /// set border color
                                            final Color color =
                                                ticketList[index].status ==
                                                        "OPEN"
                                                    ? ColorRes.red2
                                                    : ticketList[index]
                                                                .status ==
                                                            "CLOSED"
                                                        ? ColorRes.green2
                                                        : ColorRes.orange;

                                            /// set background color
                                            final Color bgColor =
                                                ticketList[index].status ==
                                                        "OPEN"
                                                    ? ColorRes.red2
                                                        .withValues(alpha:0.15)
                                                    : ticketList[index]
                                                                .status ==
                                                            "CLOSED"
                                                        ? ColorRes.green2
                                                            .withValues(alpha:0.10)
                                                        : ColorRes.orange
                                                            .withValues(alpha:0.15);

                                            return Container(
                                              decoration: BoxDecoration(
                                                color: bgColor,
                                                borderRadius:
                                                    BorderRadius.circular(500),
                                                border: Border.all(
                                                  color: color,
                                                  width: 1,
                                                ),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 10.ww,
                                                vertical: 5.ww,
                                              ),
                                              child: Text(
                                                ticketList[index]
                                                        .status
                                                        ?.capitalize ??
                                                    "",
                                                style: styleW400S12.copyWith(
                                                  color: color,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),

                                  SvgAsset(
                                    imagePath: AssetRes.nextIcon,
                                    height: 23.ww,
                                  ),
                                ],
                              ),
                            ),
                          );
                  },
                ),
        ],
      ),
    );
  }
}
