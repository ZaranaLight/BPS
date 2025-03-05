import 'dart:math' as math;

import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;

class CaptureSelfiePage extends StatefulWidget {
  const CaptureSelfiePage({super.key});

  @override
  State<CaptureSelfiePage> createState() => _CaptureSelfiePageState();
}

class _CaptureSelfiePageState extends State<CaptureSelfiePage> {
  CameraController? controller;
  bool loader = true;

  @override
  void initState() {
    initGetCamera();
    super.initState();
  }

  Future<void> initGetCamera() async {
    try {
      final list = await availableCameras();
      if (list.isNotEmpty) {
        controller = CameraController(
          list.length == 1 ? list[0] : list[1],
          ResolutionPreset.medium,
        );
        await controller?.initialize();
        refreshPage();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    loader = false;
    refreshPage();
  }

  void refreshPage() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.black,
      body: StackedLoader(
        loading: loader,
        child: Stack(
          alignment: Alignment.bottomCenter,
          fit: StackFit.expand,
          children: [
            SizedBox(
              height: 100.h,
              width: 100.w,
              child: Center(
                child: controller == null
                    ? const SizedBox()
                    : Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.rotationY(math.pi),
                        child: CameraPreview(controller!),
                      ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black12,
                    shape: BoxShape.circle,
                  ),
                  margin: const EdgeInsets.all(25),
                  child: InkWell(
                    onTap: () async {
                      loader = true;
                      refreshPage();
                      XFile? image = await controller?.takePicture();
                      if(image != null){
                        img.Image flippedImage = img.decodeJpg(await image
                            .readAsBytes())!; // reading into our variable
                        flippedImage = img.flipHorizontal(
                            flippedImage); // flip it horizontally
                        await img.encodeJpgFile(image.path, flippedImage);
                        loader = false;
                        refreshPage();
                        Get.back(result: image);
                      }
                    },
                    child: SvgAsset(
                      imagePath: AssetRes.pickPhotoIcon,
                      height: 64.ww,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
