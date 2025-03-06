import 'dart:io';

import 'package:bps_mobile/common/widget/app_image_cropper.dart';
import 'package:bps_mobile/common/widget/media_picker.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/widget/edit_name_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileDetailController extends GetxController {
  bool loader = false;
  File? profilePicture;
  String? firstName;
  String? lastName;

  bool get isNameEditMode => (firstName ?? "").isNotEmpty;

  Future<void> onProfileImgSelect() async {
    loader = true;
    update(['loader']);

    try {
      final image = await openImagePicker();
      if (image != null) {
        final result = await Get.to(
          () => AppImageCropper(imageFile: File(image)),
        );
        if (result is File) {
          profilePicture = result;
          update(['loader']);
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    loader = false;
    update(['loader']);
  }

  void onBackBtnTap() {
    Get.back();
  }

  Future<void> onAddNameTap() async {
    final result = await openEditNameDialog(
      fName: firstName,
      lName: lastName,
      isEditMode: (firstName ?? "").isNotEmpty,
    );

    if (result.length >= 2) {
      firstName = result.first;
      lastName = result.last;
      update(['loader']);
    }
  }

  void onContinueTap() {}
}
