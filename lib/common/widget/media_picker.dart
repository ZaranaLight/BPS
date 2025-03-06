import 'dart:io';

import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

Future<String?> openImagePicker({VoidCallback? onPickerTap}) async {
  ImageSource? source;
  await Get.bottomSheet(
    BottomSheet(
      backgroundColor: ColorRes.white,
      onClosing: () {},
      builder: (con) {
        return ImagePickerBox(
          onOptionTap: (value) {
            source = value;
            Get.back();
          },
        );
      },
    ),
  );

  try {
    if (source != null) {
      if (onPickerTap != null) {
        onPickerTap();
      }
      XFile? xFile = await ImagePicker().pickImage(source: source!);
      if (xFile != null) {
        File? compFile = await compressImage(File(xFile.path));
        return compFile?.path;
      }
    }
  } catch (e, stack) {
    showCatchToast(e.toString(), e, stack);
  }
  return null;
}

Future<List<String>> openMultiImagePicker({VoidCallback? onPickerTap}) async {
  ImageSource? source;
  await Get.bottomSheet(
    BottomSheet(
      onClosing: () {},
      backgroundColor: ColorRes.white,
      builder: (con) {
        return ImagePickerBox(
          onOptionTap: (value) {
            source = value;
            Get.back();
          },
        );
      },
    ),
  );

  try {
    if (source != null) {
      if (onPickerTap != null) {
        onPickerTap();
      }
      if (source == ImageSource.camera) {
        XFile? xFile =
            await ImagePicker().pickImage(source: source!, imageQuality: 50);
        File? comFile = await compressImage(File(xFile!.path));
        return comFile == null ? [] : [comFile.path];
      } else {
        List<XFile> list = await ImagePicker().pickMultiImage(imageQuality: 50);
        List<String> pathList = [];

        for (var xFile in list) {
          File? comFile = await compressImage(File(xFile.path));
          if (comFile != null) {
            pathList.add(comFile.path);
          }
        }

        return pathList;
      }
    }
  } catch (e, stack) {
    showCatchToast(e.toString(), e, stack);
  }
  return [];
}

class ImagePickerBox extends StatelessWidget {
  final Function(ImageSource) onOptionTap;

  const ImagePickerBox({super.key, required this.onOptionTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildBox(
            AssetRes.cameraImage,
            "camera".tr,
            () => onOptionTap(ImageSource.camera),
          ),
          const SizedBox(),
          buildBox(
            AssetRes.galleryImage,
            "gallery".tr,
            () => onOptionTap(ImageSource.gallery),
          ),
        ],
      ),
    );
  }

  Widget buildBox(String image, String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(
        top: Get.height / 40,
        bottom: Get.height / 60,
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(Get.width / 25),
              decoration: BoxDecoration(
                color: ColorRes.buttonColor.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                image,
                height: Get.width / 12,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: styleW600S16.copyWith(color: ColorRes.black),
            ),
          ],
        ),
      ),
    );
  }
}

Future<String?> openImgVideoPicker({VoidCallback? onPickerTap}) async {
  String? mediaType;
  await Get.bottomSheet(
    BottomSheet(
      onClosing: () {},
      backgroundColor: ColorRes.white,
      builder: (con) {
        return ImgVideoPickerBox(
          onOptionTap: (value) {
            mediaType = value;
            Get.back();
          },
        );
      },
    ),
  );

  try {
    if (mediaType != null) {
      if (onPickerTap != null) {
        onPickerTap();
      }
      XFile? xFile;
      if (mediaType == "camera_image") {
        xFile = await ImagePicker().pickImage(source: ImageSource.camera);
      } else if (mediaType == "camera_video") {
        // xFile = await Get.to(() => const RecordVideoScreen());
      } else if (mediaType == "gallery_image") {
        xFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      } else if (mediaType == "gallery_video") {
        xFile = await ImagePicker().pickVideo(source: ImageSource.gallery);
      }
      if (xFile != null) {
        // File? compFile = await compressImage(File(xFile.path));
        return xFile.path;
      }
    }
  } catch (e, stack) {
    showCatchToast(e.toString(), e, stack);
  }
  return null;
}

class ImgVideoPickerBox extends StatelessWidget {
  final Function(String) onOptionTap;

  const ImgVideoPickerBox({super.key, required this.onOptionTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildBox(
                AssetRes.galleryImage,
                "Gallery Image",
                () => onOptionTap("gallery_image"),
              ),
              const SizedBox(),
              buildBox(
                AssetRes.galleryVideo,
                "Gallery Video",
                () => onOptionTap("gallery_video"),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buildBox(
                AssetRes.cameraImage,
                "Camera Image",
                () => onOptionTap("camera_image"),
              ),
              const SizedBox(),
              buildBox(
                AssetRes.videoImage,
                "Camera Video",
                () => onOptionTap("camera_video"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBox(String image, String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(
        top: Get.height / 40,
        bottom: Get.height / 60,
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(Get.width / 25),
              decoration: BoxDecoration(
                color: ColorRes.buttonColor.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                image,
                height: Get.width / 12,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: styleW600S16.copyWith(color: ColorRes.black),
            ),
          ],
        ),
      ),
    );
  }
}
