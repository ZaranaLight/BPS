import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/screens/support/help_support/help_support_screen.dart';
import 'package:bps_mobile/screens/support/support/api.dart';
import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/screens/support/support_chat/support_chat_screen.dart';
import 'package:bps_mobile/screens/support/ticket_detail/ticket_detail_screen.dart';
import 'package:get/get.dart';

class SupportController extends GetxController {
  bool loader = false;
  bool isApiCalling = false;
  int pageIndex = 1;

  SupportTicketModel? supportTicketModel;

  void onBackBtnTap() {
    Get.back();
  }

  @override
  void onInit() {
    getAllTicketsFunction();
    super.onInit();
  }

  void onCreateNewTicketTap() {
    Get.to(() => const HelpSupportScreen())?.whenComplete((){
      getAllTicketsFunction(reset: true);
    });
  }

  void onTicketTap(
      {required String status, required String id, required TicketData model}) {
    if (status == "OPEN" || status == "IN_PROGRESS") {
      Get.to(() => SupportChatScreen(
            id: id,
            model: model,
          ))?.whenComplete(() {
        refreshAllTicketList();
      });
    } else {
      Get.to(
        () => TicketDetailScreen(
          model: model,
        ),
      );
    }
  }

  Future<void> getAllTicketsFunction({bool reset = false}) async {
    if (isApiCalling) return;

    if (supportTicketModel == null) {
      loader = true;
    }
    if(reset){
      pageIndex = 1;
    }
    isApiCalling = true;
    update(["support_screen"]);

    final response = await SupportApi.getAllTicketApi(
        pageNumber: pageIndex.toString(), pageLimit: "10");

    if (response.isNotNull && response?.status == "SUCCESS") {
      pageIndex++;

      final oldList = supportTicketModel?.data?.data ?? [];

      supportTicketModel = response;
      if(!reset){
        supportTicketModel?.data?.data =
            oldList + (supportTicketModel?.data?.data ?? []);
      }
    }
    loader = false;
    isApiCalling = false;
    update(["support_screen"]);
  }

  Future<void> refreshAllTicketList() async {
    if (isApiCalling) return;

    isApiCalling = true;
    update(["support_screen"]);

    final response = await SupportApi.getAllTicketApi(
      pageNumber: "1",
      pageLimit: (supportTicketModel?.data?.data?.length ?? 10).toString(),
    );

    if (response.isNotNull && response?.status == "SUCCESS") {
      supportTicketModel?.data?.data = (response?.data?.data ?? []);
    }
    loader = false;
    isApiCalling = false;
    update(["support_screen"]);
  }
}
