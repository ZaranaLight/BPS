import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/common/widget/success_dialog.dart';
import 'package:bps_mobile/screens/support/help_support/api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpSupportController extends GetxController {
  bool loader = false;
  String? selectedRequestType;
  final List<String> requestTypeList = [
    "deposit_issue",
    "withdraw_issue",
    "transaction_issue",
    "kyc_verification_issue",
    "wallet_issue",
    "general_inquiries",
    "app_performance_issue",
    "customer_support_issue",
    "account_access_issue",
  ];
  String requestTypeError = "";
  String? selectedPriorityStatus;
  final List<String> priorityStatusList = ["high".tr, "medium".tr, "low".tr];
  String priorityStatusError = "";
  final TextEditingController queryController = TextEditingController();
  String queryTextError = "";

  void onBackBtnTap() {
    Get.back();
  }

  void onRequestTypeChange(String? value) {
    selectedRequestType = value;
    update(['help_support']);
  }

  void onPriorityStatusChange(String? value) {
    selectedPriorityStatus = value;
    update(['help_support']);
  }

  Future<void> onSubmitTap() async {
    if (validation()) {
      if (await submitTicketApi()) {
        openSuccessDialog(
          content: "your_query_was_submitted_successfully".tr,
          onSubmitTap: () {
            Get.back();
            Get.back();
          },
          submitText: "done".tr,
        );
      }
    }
  }

  bool validation() {

    /// Request Type Validation
    if (selectedRequestType == null) {
      requestTypeError = "request_type_validation".tr;
    } else {
      requestTypeError = "";
    }

    /// Priority Status Validation
    if (selectedPriorityStatus == null) {
      priorityStatusError = "priority_status_validation".tr;
    } else {
      priorityStatusError = "";
    }

    /// query validation
    if(queryController.text.trim().isEmpty){
      queryTextError = "enter_your_query_detail".tr;
    }else{
      queryTextError = "";
    }

    update(['help_support']);
    return (queryTextError.isEmpty &&
        requestTypeError.isEmpty &&
        priorityStatusError.isEmpty);
  }

  Future<bool> submitTicketApi() async {
    loader = true;
    update(['help_support']);

    final response = await HelpSupportApi.createTicketApiFunction(
        message: queryController.text.trim(),
        status: selectedPriorityStatus?.toUpperCase() ?? "",
        requestType: selectedRequestType?.toUpperCase() ?? "");

    loader = false;
    update(['help_support']);

    if (response.isNotNull && response?.status == "SUCCESS") {
      return true;
    } else {
      return false;
    }
  }
}
