import 'dart:ui';
import 'package:bps_mobile/common/model/app_response.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../common/methods.dart';
import '../../../common/styles.dart';
import 'package:flutter/material.dart';
import '../../../utils/color_res.dart';
import '../../../common/widget/common_toast.dart';
import 'package:bps_mobile/common/extansions.dart';
import '../../dashboard/profile/api.dart';
import '../kids_access/kid_access_pass_screen.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import '../../../common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/add_new_kid/api.dart';

class AddNewKidController extends GetxController {
  final TextEditingController fName = TextEditingController();
  final TextEditingController lName = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController dob = TextEditingController();

  Map? argsData;

  String fNameError = "";
  String lNameError = "";
  String emailError = "";
  String dobError = "";

  bool loader = false;

  DateTime? kidDOB;

  @override
  void onInit() {
    argsData = Get.arguments;
    if (argsData != null && argsData!['isUpdate']) {
      fName.text = argsData!['fname'];
      lName.text = argsData!['lname'];
      email.text = argsData!['email'];
      dob.text = DateFormat('yyyy/MM/dd').format(argsData!['dob']).toString();
    }
    super.onInit();
  }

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

  Future<bool> addKidApi() async {
    loader = true;
    update(['kids']);
    AppResponse<void>? response;

    if (argsData != null && argsData!['isUpdate']) {
      response = await AddNewKidApi.updateKidAPIFunction(
        id: "${argsData!['id']}",
        fName: fName.text,
        lName: lName.text,
        email: email.text,
        dob: dob.text,
      );

      loader = false;
      update(['kids']);
      if (response?.isSuccess == true) {
        Get.back();
        showCustomToast(response?.message ?? "");
        return true;
      } else {
        return false;
      }
    } else {
      response = await AddNewKidApi.addNewKidAPIFunction(
        fName: fName.text,
        lName: lName.text,
        email: email.text,
        dob: dob.text,
      );
      loader = false;
      update(['kids']);
      if (response?.isSuccess == true) {
        // Get.to(() => const KidAccessPassScreenen());
        Get.back();
        showCustomToast(response?.message ?? "");
        return true;
      } else {
        return false;
      }
    }

    // loader = false;
    // update(['kids']);

    // fName.clear();
    // lName.clear();
    // email.clear();
    // dob.clear();

    // if (response?.isSuccess == true) {
    //   Get.to(() => const KidAccessPassScreen());
    //   showCustomToast(response?.message ?? "");
    //   return true;
    // } else {
    //   return false;
    // }
  }

  Future<void> show() async {
    await Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 20.ww),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(21),
          ),
          child: Container(
            width: 100.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(21),
              color: ColorRes.white,
              boxShadow: [
                BoxShadow(
                  color: ColorRes.black.withValues(alpha: 0.35),
                  offset: const Offset(0, 3.57),
                  blurRadius: 17,
                ),
              ],
            ),
            padding: EdgeInsets.symmetric(horizontal: 18.ww),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Space
                31.hh.spaceVertical,

                /// Title
                Text(
                  argsData != null && argsData!['isUpdate']
                      ? "update".tr
                      : "add".tr,
                  style: styleW500S25.copyWith(
                    color: ColorRes.buttonColor,
                  ),
                  textAlign: TextAlign.center,
                ),

                /// Content Text
                Text(
                  argsData != null && argsData!['isUpdate']
                      ? "are_you_sure_you_want_to_update_kid".tr
                      : "are_you_sure_you_want_to_add_kid".tr,
                  style: styleW400S14.copyWith(
                    color: ColorRes.grey6,
                  ),
                ),

                /// Space
                21.hh.spaceVertical,

                Row(
                  children: [
                    Expanded(
                      child: CommonAppButton(
                        height: 47,
                        title: argsData != null && argsData!['isUpdate']
                            ? "Yes, update".tr
                            : "Yes, Add".tr,
                        padding: EdgeInsets.zero,
                        bgColor: ColorRes.buttonColor,
                        onTap: () async {
                          Get.back();
                          addKidApi();
                        },
                      ),
                    ),

                    /// Space
                    24.ww.spaceHorizontal,
                    Expanded(
                      child: OutlineAppButton(
                        height: 47,
                        title: "No",
                        padding: EdgeInsets.zero,
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ),
                  ],
                ),

                /// Space
                30.hh.spaceVertical,
              ],
            ),
          ),
        ),
      ),
      barrierColor: ColorRes.black3.withValues(alpha: 0.29),
    );
  }

  Future<void> addKidBtn() async {
    if (validation()) {
      show();
      // if(await addKidApi()){
      // }
    }
  }
}
