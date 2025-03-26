import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/add_new_kid/add_new_kid_con.dart';

import '../../../common/loader.dart';

class AddNewKidScreen extends StatelessWidget {
  const AddNewKidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddNewKidController());
    return GetBuilder<AddNewKidController>(
      id: "kids",
      builder: (addNewKidController) {
        return StackedLoader(
          loading: addNewKidController.loader,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: false,
              automaticallyImplyLeading: false,
              actions: [
                backButton(),
              ],
              backgroundColor: Colors.transparent,
              title: Text("add_new_kid".tr),
            ),
            bottomNavigationBar: SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.ww),
                child: CommonAppButton(
                  title: (addNewKidController.argsData != null &&
                          addNewKidController.argsData!.containsKey('isUpdate'))
                      ? "update".tr
                      : "add".tr,
                  onTap: () {
                    addNewKidController.addKidBtn();
                    // addNewKidController.show();
                  },
                ),
              ),
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "first_name".tr,
                    style: styleW500S16,
                  ),
                  8.hh.spaceVertical,
                  AppTextField(
                    controller: addNewKidController.fName,
                    hintText: "enter_first_name_of_the_kid".tr,
                    errorText: addNewKidController.fNameError,
                    textInputType: TextInputType.text,
                  ),
                  16.hh.spaceVertical,
                  Text(
                    "last_name".tr,
                    style: styleW500S16,
                  ),
                  8.hh.spaceVertical,
                  AppTextField(
                    controller: addNewKidController.lName,
                    hintText: "enter_last_name_of_the_kid".tr,
                    errorText: addNewKidController.lNameError,
                    textInputType: TextInputType.text,
                  ),
                  16.hh.spaceVertical,
                  Text(
                    "email".tr,
                    style: styleW500S16,
                  ),
                  8.hh.spaceVertical,
                  AppTextField(
                    controller: addNewKidController.email,
                    hintText: "enter_email_of_the_kid".tr,
                    textInputType: TextInputType.emailAddress,
                    errorText: addNewKidController.emailError,
                  ),
                  16.hh.spaceVertical,
                  Text(
                    "kid_DOB".tr,
                    style: styleW500S16,
                  ),
                  8.hh.spaceVertical,
                  AppTextField(
                    controller: addNewKidController.dob,
                    readOnly: true,
                    hintText: "enter_your_kid_date_of_birth".tr,
                    errorText: addNewKidController.dobError,
                    onTap: () async {
                      addNewKidController.kidDOB = await showDatePicker(
                        context: Get.context!,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2006, 8),
                        lastDate: DateTime.now(),
                      );
                      addNewKidController.datepick();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget backButton() {
    return InkWell(
      onTap: Get.back,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 18.ww,
        ),
        child: Text(
          "back".tr,
          style: styleW500S14.copyWith(
            color: ColorRes.grey9,
          ),
        ),
      ),
    );
  }
}
