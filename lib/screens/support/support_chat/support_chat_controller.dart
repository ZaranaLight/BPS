import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/screens/support/support/model/create_ticket_model.dart';
import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/screens/support/support_chat/api.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SupportChatController extends GetxController {
  bool loader = false;
  final TextEditingController msgController = TextEditingController();
  ScrollController scrollController = ScrollController();
  bool isJumpBtnVisible = false;
  String id = "";

  CreateTicketModel? updateTicketModel;
  List<TicketDetailData> msgList = [];

  @override
  void onInit() {
    scrollController.addListener(() {
      bool tempValue = (scrollController.position.pixels > 60);
      if (tempValue != isJumpBtnVisible) {
        isJumpBtnVisible = tempValue;
        update(['jump_to_bottom']);
      }
    });
    super.onInit();
  }

  void fillValue({
    required String value,
    TicketData? ticketData,
  }) {
    id = value;
    msgList = ticketData?.data ?? [];
    msgList = msgList.reversed.toList();
  }

  void onBackBtnTap() {
    Get.back();
  }

  void onJumpToBottomBtnTap() {
    scrollController.animateTo(
      0,
      duration: 200.milliseconds,
      curve: Curves.linear,
    );
  }

  void onMsgSend() {
    msgList.insert(
      0,
      TicketDetailData(
        time: DateTime.now(),
        by: "CLIENT",
        message: msgController.text,
      ),
    );
    onJumpToBottomBtnTap();
    if(isJumpBtnVisible){
    }

    /// send mg to api
    sendMessageToApi();
    msgController.clear();
    update(['msg_list']);
  }

  Future<void> sendMessageToApi()async{

    loader = true;
    update(['msg_list']);

    final response = await SupportChatApi.sendMgApiSupport(message: msgController.text.trim(), id: id);

    if(response.isNotNull && response?.status == "SUCCESS"){
      updateTicketModel = response;
      msgList = updateTicketModel?.data?.data ?? msgList;
      msgList = msgList.reversed.toList();
    }

    loader = false;
    update(['msg_list']);
  }

  Future<void> refreshMessageApi()async {
    loader = true;
    update(['msg_list']);
    final response = await SupportChatApi.getMgApiSupport(id: id);

    if(response.isNotNull && response?.status == "SUCCESS"){
      updateTicketModel = response;
      msgList = updateTicketModel?.data?.data ?? msgList;
      msgList = msgList.reversed.toList();
    }
    loader = false;
    update(['msg_list']);
  }
}
