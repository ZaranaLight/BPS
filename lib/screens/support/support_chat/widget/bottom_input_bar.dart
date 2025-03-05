import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support_chat/support_chat_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomInputBar extends StatelessWidget {
  const BottomInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    final SupportChatController controller = Get.find<SupportChatController>();
    return Container(
      color: ColorRes.grey8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(12.5.ww),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              color: ColorRes.lightGrey,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller.msgController,
                      style: styleW400S16.copyWith(
                        color: ColorRes.black2,
                      ),
                      maxLines: 5,
                      minLines: 1,
                      textInputAction: TextInputAction.newline,
                      decoration: InputDecoration(
                        hintText: "type_a_message".tr,
                        hintStyle: styleW400S16.copyWith(
                          color: ColorRes.grey9,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 14,
                        ),
                        isDense: true,
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: controller.onMsgSend,
                      borderRadius: BorderRadius.circular(500),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.76,
                          vertical: 7,
                        ),
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorRes.buttonColor,
                          ),
                          padding:
                              const EdgeInsets.fromLTRB(6.67, 8.9, 5.88, 8.18),
                          child: const SvgAsset(
                            imagePath: AssetRes.arrowRight,
                            height: 7.92,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
