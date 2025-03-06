import 'dart:ui';

import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/app_textfield.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<List<String>> openEditNameDialog({
  String? fName,
  String? lName,
  bool? isEditMode,
}) async {
  final result = await Get.dialog(
    BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 20.ww),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(21),
        ),
        child: EditNameDialog(
          fName: fName,
          lName: lName,
          isEditMode: isEditMode ?? false,
        ),
      ),
    ),
    barrierColor: ColorRes.black3.withValues(alpha: 0.29),
  );

  if (result is List<String>) {
    return result;
  }
  return [];
}

class EditNameDialog extends StatelessWidget {
  EditNameDialog({
    super.key,
    String? fName,
    String? lName,
    this.isEditMode = false,
  }) : state = ValueNotifier(EditNameState(
          fNameStr: fName,
          lNameStr: lName,
        ));

  final ValueNotifier<EditNameState> state;
  final bool isEditMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: ColorRes.white,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 15.ww,
      ),
      child: ValueListenableBuilder<EditNameState>(
        valueListenable: state,
        builder: (context, state, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Space
              22.hh.spaceVertical,

              /// Close Button
              Align(
                alignment: Alignment.centerRight,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: Get.back,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.ww,
                        vertical: 13.ww,
                      ),
                      child: SvgAsset(
                        imagePath: AssetRes.closeIcon,
                        height: 16.ww,
                      ),
                    ),
                  ),
                ),
              ),

              Center(
                child: Text(
                  isEditMode ? "edit_name".tr : "add_name".tr,
                  style: styleW600S20.copyWith(
                    color: ColorRes.black2,
                  ),
                ),
              ),

              /// Space
              20.hh.spaceVertical,

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.71.ww,
                ),
                child: Column(
                  children: [
                    AppTextField(
                      controller: state.fNameController,
                      header: "first_name".tr,
                      hintText: "enter_your_first_name".tr,
                      errorText: state.fNameError,
                    ),

                    /// Space
                    20.hh.spaceVertical,

                    AppTextField(
                      controller: state.lNameController,
                      header: "last_name".tr,
                      hintText: "enter_your_last_name".tr,
                      errorText: state.lNameError,
                    ),
                  ],
                ),
              ),

              /// Space
              26.hh.spaceVertical,

              CommonAppButton(
                height: 43,
                padding: EdgeInsets.zero,
                title: isEditMode ? "save_changes".tr : "add".tr,
                textColor: ColorRes.white,
                onTap: () {
                  if (validation()) {
                    final List<String> results = [
                      state.fNameController.text,
                      state.lNameController.text,
                    ];
                    Get.back(result: results);
                  }
                },
              ),

              /// Space
              25.hh.spaceVertical,
            ],
          );
        },
      ),
    );
  }

  bool validation() {
    /// First Name Validation
    if (state.value.fNameController.text.trim().isEmpty) {
      state.value = state.value.copyWith(
        fNameError: "first_name_error".tr,
      );
    } else {
      state.value = state.value.copyWith(
        fNameError: "",
      );
    }

    /// Last Name Validation
    if (state.value.lNameController.text.trim().isEmpty) {
      state.value = state.value.copyWith(
        lNameError: "last_name_error".tr,
      );
    } else {
      state.value = state.value.copyWith(
        lNameError: "",
      );
    }
    return state.value.fNameError.isEmpty && state.value.lNameError.isEmpty;
  }
}

class EditNameState {
  EditNameState({
    this.fNameError = "",
    this.lNameError = "",
    String? fNameStr,
    String? lNameStr,
  })  : fNameController = TextEditingController(text: fNameStr),
        lNameController = TextEditingController(text: lNameStr);

  final TextEditingController fNameController;
  final TextEditingController lNameController;
  final String fNameError;
  final String lNameError;

  EditNameState copyWith({
    String? fNameError,
    String? lNameError,
    String? fNameStr,
    String? lNameStr,
  }) {
    return EditNameState(
      fNameStr: fNameStr ?? fNameController.text,
      lNameStr: lNameStr ?? lNameController.text,
      fNameError: fNameError ?? this.fNameError,
      lNameError: lNameError ?? this.lNameError,
    );
  }
}
