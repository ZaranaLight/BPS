import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/image_widgets.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/material.dart';

class ChatItem extends StatelessWidget {
  final TicketDetailData model;
  final bool showDateBadge;

  const ChatItem({
    super.key,
    required this.model,
    this.showDateBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    bool isMyMsg = model.by?.toUpperCase() == "CLIENT";
    return Column(
      crossAxisAlignment: isMyMsg ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        if(showDateBadge)
          _alertBox(),

        if(isMyMsg)
          _myView()
        else
          _receiverView(),
      ],
    );
  }

  Widget _alertBox() {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Center(
        child: Text(
          getDayName(DateTime.tryParse((model.time?.toLocal()).toString())),
          style: styleW400S12,
        ),
      ),
    );
  }

  Widget _myView() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _textView(),
        SizedBox(width: 10.ww),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: CachedImage(
            "https://imgv3.fotor.com/images/slider-image/Female-portrait-picture-enhanced-with-better-clarity-and-higher-quality-using-Fotors-free-online-AI-photo-enhancer.jpg",
            // model.sender?.profilePicture,
            height: 20.ww,
            width: 20.ww,
            boarderRadius: 200,
          ),
        ),
      ],
    );
  }

  Widget _receiverView() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 20.ww,
                width: 20.ww,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorRes.green3)
                ),
                child: CachedImage(
                  "https://thumbor.forbes.com/thumbor/fit-in/1290x/https://www.forbes.com/advisor/wp-content/uploads/2022/08/free_online_class.jpeg.jpg",
                  height: 18.ww,
                  width: 18.ww,
                  boarderRadius: 200,
                ),
              ),
              Positioned(
                bottom: -2.ww,
                right: -2.ww,
                child: Container(
                  height: 8.ww,
                  width: 8.ww,
                  decoration: BoxDecoration(
                    color: ColorRes.green3,
                    shape: BoxShape.circle,
                    border: Border.all(color: ColorRes.lightGreen2)
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 10.ww),
        _textView(),
      ],
    );
  }

  Widget _textView() {
    bool isMyMsg = model.by?.toUpperCase() == "CLIENT";
    return Container(
      constraints: BoxConstraints(
        minWidth: 80,
        maxWidth: 100.w - (2 * Constants.horizontalPadding) - 30.ww,
      ),
      decoration: BoxDecoration(
        color: isMyMsg
            ? ColorRes.buttonColor.withValues(alpha:0.22)
            : ColorRes.lightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            isMyMsg ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            model.message ?? '',
            style: styleW400S14.copyWith(
              color: isMyMsg ? ColorRes.darkBlue : ColorRes.grey9,
            ),
          ),
          const SizedBox(width: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _timeText(model.time, false),
              SizedBox(width: 4.ww),
              Visibility(
                visible: isMyMsg,
                child: SvgAsset(
                  imagePath: AssetRes.checkRounded,
                  height: 13.33.ww,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeText(DateTime? dateTime, bool isSender) {
    if (dateTime == null) {
      return const SizedBox();
    }
    return Text(
      dateTime.toLocal().chatMsgFormattedDateTime(),
      style: styleW400S11.copyWith(
        color: isSender ? ColorRes.grey9 : ColorRes.grey10,
      ),
    );
  }
}
