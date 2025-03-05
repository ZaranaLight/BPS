import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_logo_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/screens/support/support_chat/support_chat_controller.dart';
import 'package:bps_mobile/screens/support/support_chat/widget/bottom_input_bar.dart';
import 'package:bps_mobile/screens/support/support_chat/widget/chat_item.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportChatScreen extends StatelessWidget {
  final String id;
  final TicketData? model;

  SupportChatScreen({super.key, required this.id, this.model}) {
    final supportController = Get.put(SupportChatController());
    supportController.fillValue(value: id, ticketData: model);
  }


  @override
  Widget build(BuildContext context) {
    Get.put(SupportChatController());
    return Scaffold(
      body: GetBuilder<SupportChatController>(
        id: "loader",
        builder: (controller) {
          return StackedLoader(
            loading: controller.loader,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// space
                SizedBox(height: 13.06.hh),
                topBar(controller),

                /// Space
                SizedBox(
                  height: 6.hh,
                ),

                /// Title
                Padding(
                  padding: EdgeInsets.only(left: Constants.horizontalPadding),
                  child: Text("customer_helpdesk".tr, style: styleW600S24),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      chatList(),
                      Positioned(
                        right: 10,
                        child: InkWell(
                          onTap: controller.refreshMessageApi,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 10.hh, horizontal: 12.ww),
                            decoration: BoxDecoration(
                                color: ColorRes.lightBlue,
                                borderRadius: BorderRadius.circular(12)
                            ),
                            child: Text("refresh".tr, style: styleW500S17,),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: jumpButton(),
                      ),
                    ],
                  ),
                ),
                const BottomInputBar(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget topBar(SupportChatController controller) {
    return SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.ww),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AppLogoWidget(),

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
          ),
        ),
    );
  }

  Widget chatList() {
    return GetBuilder<SupportChatController>(
      id: "msg_list",
      builder: (controller) {
        return ListView.builder(
          controller: controller.scrollController,
          itemCount: controller.msgList.length,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          reverse: true,
          padding: EdgeInsets.all(Constants.horizontalPadding),
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ChatItem(
                model: controller.msgList[index],
                showDateBadge: (index == controller.msgList.length - 1) ||
                    !isSameDate(controller.msgList[index].time?.toLocal(),
                        controller.msgList[index + 1].time?.toLocal()),

              ),
            );
          },
        );
      },
    );
  }

  Widget jumpButton() {
    return GetBuilder<SupportChatController>(
      id: "jump_to_bottom",
      builder: (controller) {
        if (!controller.isJumpBtnVisible) {
          return const SizedBox();
        }
        return InkWell(
          onTap: controller.onJumpToBottomBtnTap,
          child: Container(
            height: 30.ww,
            width: 30.ww,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: ColorRes.buttonColor,
            ),
            child: const Center(
              child: Icon(
                Icons.arrow_downward_sharp,
                color: ColorRes.white,
                size: 20,
              ),
            ),
          ),
        );
      },
    );
  }
}
