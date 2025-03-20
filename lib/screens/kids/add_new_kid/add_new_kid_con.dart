import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/screens/kids/add_new_kid/widget/add_kid_diloge.dart';

class AddNewKidController extends GetxController {
  final TextEditingController fName = TextEditingController();
  final TextEditingController lName = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController dob = TextEditingController();

  String fNameError = "";
  String lNameError = "";
  String emailError = "";
  String dobError = "";

  DateTime? kidDOB;

  void datepick() {
    if (kidDOB != null) {
      dob.text = DateFormat('yyyy/MM/dd').format(kidDOB!);
      update(['kids']);
    }
  }

  bool validation() {
    if (fName.text.trim().isEmpty) {
      fNameError = "first_name_error".tr;
    } else {
      fNameError = "";
    }

    if (lName.text.trim().isEmpty) {
      lNameError = "last_name_error".tr;
    } else {
      lNameError = "";
    }

    if (email.text.trim().isEmpty) {
      emailError = "email_error".tr;
    } else if (!GetUtils.isEmail(email.text.trim())) {
      emailError = "email_validation".tr;
    } else {
      emailError = "";
    }

    if (dob.text.trim().isEmpty) {
      dobError = "dob_error".tr;
    } else {
      dobError = "";
    }

    update(['kids']);

    return (fNameError.isEmpty &&
        lNameError.isEmpty &&
        emailError.isEmpty &&
        dobError.isEmpty);
  }

  Future<void> addKidBtn() async {
    if (validation()) {
      await AddKidDialog.show();
    }
  }
}
