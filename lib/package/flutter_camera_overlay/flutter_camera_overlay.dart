import 'dart:io';
import 'dart:ui' as ui;

import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/package/flutter_camera_overlay/model.dart';
import 'package:bps_mobile/package/flutter_camera_overlay/overlay_shape.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

typedef FileCallback = void Function(File file);

class CameraOverlay extends StatefulWidget {
  const CameraOverlay(
    this.camera,
    this.model,
    this.onCapture, {
    super.key,
    this.flash = false,
    this.label,
    this.info,
    this.loadingWidget,
    this.infoMargin,
  });

  final CameraDescription camera;
  final OverlayModel model;
  final bool flash;
  final FileCallback onCapture;
  final String? label;
  final String? info;
  final Widget? loadingWidget;
  final EdgeInsets? infoMargin;

  @override
  FlutterCameraOverlayState createState() => FlutterCameraOverlayState();
}

class FlutterCameraOverlayState extends State<CameraOverlay> {
  FlutterCameraOverlayState();

  late CameraController controller;
  bool loader = false;

  @override
  void initState() {
    super.initState();
    controller = CameraController(widget.camera, ResolutionPreset.veryHigh);
    controller.initialize().then((_) {
      if (!mounted) {
        return;
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget loadingWidget = widget.loadingWidget ??
        Container(
          color: Colors.white,
          height: double.infinity,
          width: double.infinity,
          child: const Align(
            alignment: Alignment.center,
            child: Text('loading camera'),
          ),
        );

    if (!controller.value.isInitialized) {
      return loadingWidget;
    }

    controller
        .setFlashMode(widget.flash == true ? FlashMode.auto : FlashMode.off);
    Color barrierColor = Colors.black.withValues(alpha:0.5);
    return StackedLoader(
      loading: loader,
      child: Stack(
        alignment: Alignment.bottomCenter,
        fit: StackFit.expand,
        children: [
          SizedBox(
            height: 100.h,
            width: 100.w,
            child: Center(child: CameraPreview(controller)),
          ),
          Column(
            children: [
              Expanded(
                child: Container(
                  width: 100.w,
                  color: barrierColor,
                ),
              ),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        color: barrierColor,
                      ),
                    ),
                    OverlayShape(widget.model, barrierColor: barrierColor),
                    Expanded(
                      child: Container(
                        color: barrierColor,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  width: 100.w,
                  color: barrierColor,
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: 15.ww,top: 25.hh),
            child: InkWell(
              onTap: (){
                Get.back();
              },
              child: Align(
                alignment: Alignment.topLeft,
                child: SafeArea(
                  child: Icon(
                    Icons.arrow_back_ios_outlined,
                    color: ColorRes.white,
                    size: 20.ww,
                  ),
                ),
              ),
            ),
          ),
          if (widget.label != null || widget.info != null)
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: widget.infoMargin ??
                    const EdgeInsets.only(top: 100, left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.label != null)
                      Text(
                        widget.label!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700),
                      ),
                    if (widget.info != null)
                      Flexible(
                        child: Text(
                          widget.info!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                  ],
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
                  onTap: () {
                    onCaptureImgTap();
                  },
                  child: SvgAsset(
                    imagePath: AssetRes.pickPhotoIcon,
                    height: 64.ww,
                  ),
                ),
                /*child: IconButton(
                  enableFeedback: true,
                  color: Colors.white,
                  onPressed: onCaptureImgTap,
                  icon: const Icon(
                    Icons.camera,
                  ),
                  iconSize: 72,
                ),*/
              ),
            ),
          ),
        ],
      ),
    );
  }

  void onCaptureImgTap() async {
    loader = true;
    if (mounted) {
      setState(() {});
    }
    vibratePhone();
    XFile file = await controller.takePicture();
    final Uint8List bytes = await file.readAsBytes();
    final ui.Codec codec = await ui.instantiateImageCodec(bytes);
    final ui.FrameInfo frame = await codec.getNextFrame();
    await _cropCenterImage(frame.image, file);
    loader = false;
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> vibratePhone() async {
    for (int i = 10; i > 0; i--) {
      await HapticFeedback.vibrate();
    }
  }

  Future<void> _cropCenterImage(ui.Image fullImage, XFile xfile) async {
    final double originalAspectRatio = fullImage.width / fullImage.height;
    double desiredAspectRatio = widget.model.ratio ?? 1.79;

    double cropWidth, cropHeight;

    if (originalAspectRatio > desiredAspectRatio) {
      // Image is wider than desired, crop based on height
      cropHeight = fullImage.height.toDouble();
      cropWidth = (cropHeight * desiredAspectRatio) - (fullImage.width * 0.1);
    } else {
      // Image is narrower than desired, crop based on width
      cropWidth = fullImage.width.toDouble() - (fullImage.width * 0.1);
      cropHeight = cropWidth / desiredAspectRatio;
    }

    // Calculate the starting x and y positions for centered cropping
    final int startX = (fullImage.width - cropWidth).round() ~/ 2;
    final int startY = (fullImage.height - cropHeight).round() ~/ 2;

    // Crop the image using the `image` package
    final img.Image originalImage = img.decodeImage(await xfile.readAsBytes())!;
    final img.Image croppedImage = img.copyCrop(
      originalImage,
      x: startX,
      y: startY,
      width: cropWidth.floor(),
      height: cropHeight.floor(),
    );

    final directory = await getApplicationDocumentsDirectory();
    final path =
        '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

    // Save the cropped image
    final File croppedFile = File(path);
    await croppedFile.writeAsBytes(img.encodeJpg(croppedImage));

    widget.onCapture(croppedFile);
  }
}
