import 'dart:io';

import 'package:bps_mobile/common/widget/capture_selfie_page.dart';
import 'package:bps_mobile/common/widget/success_dialog.dart';
import 'package:bps_mobile/screens/dashboard/dashboard_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/api.dart';
import 'package:bps_mobile/screens/kyc/choose_document/camera_access_denied_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/camera_access_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/selfie_notice_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/upload_document_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/verify_selfie_screen.dart';
import 'package:bps_mobile/screens/kyc/choose_document/widget/open_camera_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ChooseDocumentController extends GetxController {
  XFile? selectedImg;
  File? frontIdImg;
  File? backIddImg;

  bool loader = false;

  void uploadSelfieBtn() async {
    selectedImg = null;
    try {
      final result = await Get.to(() => const CaptureSelfiePage());
      if (result is XFile) {
        selectedImg = result;
      }
      update(["verify_selfie"]);
    } catch (e) {
      debugPrint("Error taking picture: $e");
    }
  }

  void submitSelfiePhoto() async {
    if (selectedImg != null) {
      if (await submitKYCApiFunction(
          type: "photo", doc: File(selectedImg!.path))) {
        openSuccessDialog(
          content: "you_will_be_verified_once_your_profile_is_verified".tr,
          onSubmitTap: () {
            Get.offAll(() => const DashboardScreen());
          },
          submitText: "done".tr,
        );
      }
    }
  }

  Future<void> verifyIdentityOnTap() async {
    PermissionStatus status = await Permission.camera.status;
    if (status.isGranted || status.isLimited) {
      // success
      Get.to(() => const UploadDocumentScreen());
    } else if (status.isDenied) {
      Get.to(() => const AllowCameraAccessScreen());
    } else if (status.isPermanentlyDenied || status.isRestricted) {
      Get.to(() => const CameraAccessDeniedScreen());
    } else {}
  }

  Future<void> enableCameraBtn() async {
    final result = await Permission.camera.request();
    if (result.isGranted || result.isLimited) {
      // success
      Get.to(() => const UploadDocumentScreen());
    } else if (result.isPermanentlyDenied || result.isRestricted) {
      Get.off(() => const CameraAccessDeniedScreen());
    }
  }

  /// open setting screen in phone
  Future<void> enableSettingBtn() async {
    await openAppSettings();

    /// check permission
    PermissionStatus status = await Permission.camera.status;
    if (status.isGranted || status.isLimited) {
      // success
      Get.to(() => const UploadDocumentScreen());
    }
  }

  String frontDocError = "";
  String backDocError = "";

  void uploadDocumentBtn() async {
    if (frontIdImg != null && backIddImg != null) {
      bool result = false;

      result =
          await submitKYCApiFunction(type: "passportFront", doc: frontIdImg!);

      /// api call for submit doc
      if (result) {
        result =
            await submitKYCApiFunction(type: "passportBack", doc: backIddImg!);
      }

      if (result) {
        Get.to(() => const SelfieNoticeScreen());
      }
    } else if (frontIdImg == null) {
      frontDocError = "please_upload_your_front_photo_of_your_doc".tr;
      backDocError = "";
      update(['upload_doc']);
    } else {
      backDocError = "please_upload_your_back_photo_of_your_doc".tr;
      frontDocError = "";
      update(['upload_doc']);
    }
  }

  Future<bool> submitKYCApiFunction(
      {required String type, required File doc}) async {
    loader = true;
    if (type == "photo") {
      update(['verify_selfie']);
    } else {
      update(['upload_doc']);
    }

    final response =
        await ChooseDocApi.uploadDocuments(docType: type, file: doc);

    loader = false;
    if (type == "photo") {
      update(['verify_selfie']);
    } else {
      update(['upload_doc']);
    }

    return response;
  }

  void nextBtn() {
    Get.to(() => const VerifyYourSelfieScreen());
  }

  /// in upload doc screen
  Future<void> uploadDocumentFunction({bool isFront = true}) async {
    final result = await Get.to(() => const OpenCameraScreen());
    if (result is File) {
      if (isFront) {
        frontIdImg = result;
      } else {
        backIddImg = result;
      }
      update(['upload_doc']);
    }
  }

  void retakeDocumentFunction() {
    frontIdImg = null;
    backIddImg = null;
    update(['upload_doc']);
  }
}
