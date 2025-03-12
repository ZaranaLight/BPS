import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AddNewKidController extends GetxController {
  final TextEditingController fName = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phoneNo = TextEditingController();
  final TextEditingController dob = TextEditingController();

  String fNameError = "";
  String emailError = "";
  String phoneNoError = "";
  String dobError = "";

  bool validation() {
    /// First Name Validation
    if (fName.text.trim().isEmpty) {
      fNameError = "first_name_error".tr;
    } else {
      fNameError = "";
    }

    /// Email Validation
    if (email.text.trim().isEmpty) {
      emailError = "email_error".tr;
    } else if (!GetUtils.isEmail(email.text.trim())) {
      emailError = "email_validation".tr;
    } else {
      emailError = "";
    }

    /// Phone Number Validation
    if (phoneNo.text.trim().isEmpty) {
      phoneNoError = "phone_number_error".tr;
    } else if (phoneNo.text.length <= 7) {
      phoneNoError = "valid_phone_number_error".tr;
    } else if (phoneNo.text.length > 15) {
      phoneNoError = "valid_phone_number_error".tr;
    } else {
      phoneNoError = "";
    }

    /// Date of Birth (DOB) Validation
    if (dob.text.trim().isEmpty) {
      dobError = "dob_error".tr;
    } else {
      dobError = "";
    }

    update(['register']);

    return (fNameError.isEmpty &&
        emailError.isEmpty &&
        phoneNoError.isEmpty &&
        dobError.isEmpty);
  }

  Future<void> addKidBtn() async {
    if (validation()) {}
  }
}
