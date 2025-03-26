import 'dart:convert';
import 'dart:io';

import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/widget/app_image_cropper.dart';
import 'package:bps_mobile/common/widget/common_toast.dart' show showErrorMsg, showSuccessToast;
import 'package:bps_mobile/common/widget/media_picker.dart';
import 'package:bps_mobile/screens/auth/model/login_with_pin_model.dart';
import 'package:bps_mobile/screens/dashboard/profile/api.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/widget/edit_name_dialog.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileDetailController extends GetxController {
  bool loader = false;
  File? profilePicture;
  String? firstName;
  String? lastName;

  bool get isNameEditMode => (firstName ?? "").isNotEmpty;

  bool get isContinueBtnEnable {
    if (userData?.firstName != firstName) {
      return true;
    }
    if (userData?.lastName != lastName) {
      return true;
    }
    if (profilePicture != null) {
      return true;
    }
    return false;
  }

  @override
  void onInit() {
    init();
    super.onInit();
  }

  void init() {
    firstName = userData?.firstName;
    lastName = userData?.lastName;
    update(["loader"]);
  }

  Future<void> onProfileImgSelect() async {
    if(userData?.role == "KID"){
      showErrorMsg("you_are_not_eligible_to_change_any_name_or_your_profile_photo".tr);
      return;
    }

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
    if(userData?.role == "KID"){
      showErrorMsg("you_are_not_eligible_to_change_any_name_or_your_profile_photo".tr);
      return;
    }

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

  Future<void> onContinueTap() async {
    loader = true;
    update(["loader"]);
    final model = await ProfileApi.updateUserProfile(
      fName: firstName,
      lName: lastName,
      profilePicture: profilePicture,
    );

    if (model != null) {
      UserModel? userModel = userData?.copyWith(
        firstName: model.firstName,
        lastName: model.lastName,
        profileImage: model.profileImage,
      );
      await PrefService.set(PrefKeys.userData, jsonEncode(userModel?.toJson()));
      await deleteImageFromCache(userModel?.profileImage);

      Get.back(result: true);
    }
    loader = false;
    update(["loader"]);
  }
}
