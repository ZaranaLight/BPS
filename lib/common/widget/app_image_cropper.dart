import 'dart:async';
import 'dart:io';

import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:custom_image_crop/custom_image_crop.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class AppImageCropper extends StatefulWidget {
  final File imageFile;

  const AppImageCropper({super.key, required this.imageFile});

  @override
  State<AppImageCropper> createState() => _AppImageCropperState();
}

class _AppImageCropperState extends State<AppImageCropper> {
  CustomImageCropController controller = CustomImageCropController();
  ValueNotifier<int> valueNotifier = ValueNotifier(0);
  bool isInit = false;
  Timer? timer;
  bool loader = true;
  bool stackLoader = false;
  double imageRatio = 1;

  @override
  void initState() {
    Future.delayed(1000.milliseconds, () {
      isInit = true;
      getImageRatio();
      if (mounted) {
        setState(() {});
      }
      timer?.cancel();
      timer = Timer.periodic(
        50.milliseconds,
        (timer) {
          valueNotifier.value = valueNotifier.value + 1;
        },
      );
    });
    super.initState();
  }

  Future<void> getImageRatio() async {
    var decodedImage =
        await decodeImageFromList(widget.imageFile.readAsBytesSync());
    imageRatio = decodedImage.width / decodedImage.height;
    loader = false;
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    controller.dispose();
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.white,
      body: StackedLoader(
        loading: stackLoader,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Space
              SizedBox(height: 10.hh),

              backButton(),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Constants.horizontalPadding,
                ),
                child: Text(
                  "crop_photo".tr,
                  style: styleW500S32.copyWith(
                    color: ColorRes.black,
                  ),
                ),
              ),

              /// Space
              SizedBox(height: 5.hh),

              Expanded(
                child: Builder(
                  builder: (con) {
                    if (loader) {
                      return const SmallLoader();
                    }
                    return SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: Constants.horizontalPadding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// Space
                          SizedBox(height: 12.hh),

                          cropWidget(),

                          /// Space
                          SizedBox(height: 26.hh),

                          Text("straighten".tr, style: styleW400S12),

                          /// Space
                          SizedBox(height: 15.hh),

                          if (isInit)
                            ValueListenableBuilder<int>(
                              valueListenable: valueNotifier,
                              builder: (con, value, child) {
                                final value =
                                    controller.cropImageData?.scale ?? 1;
                                return SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    activeTrackColor: ColorRes.black,
                                    inactiveTrackColor: ColorRes.grey9,
                                    inactiveTickMarkColor: ColorRes.grey9,
                                    thumbColor: ColorRes.black,
                                    trackHeight: 10,
                                    overlayShape: const RoundSliderOverlayShape(
                                        overlayRadius: 0),
                                    thumbShape:
                                        const CircleThumbShape(thumbRadius: 11),
                                  ),
                                  child: Slider(
                                    value: value < 1 ? 1 : value,
                                    min: 1,
                                    max: 10,
                                    onChanged: (value) {
                                      controller.setData(
                                        CropImageData(
                                          scale: value,
                                          angle:
                                              controller.cropImageData?.angle ??
                                                  0,
                                          x: controller.cropImageData?.x ?? 0,
                                          y: controller.cropImageData?.y ?? 0,
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),

                          /// Space
                          SizedBox(height: 60.hh),

                          CommonAppButton(
                            height: 61,
                            title: "continue".tr,
                            onTap: () async {
                              stackLoader = true;
                              if (mounted) {
                                setState(() {});
                              }
                              final image = await controller.onCropImage();
                              if (image != null) {
                                final dir =
                                    await getApplicationCacheDirectory();
                                String fileName =
                                    widget.imageFile.path.split("/").last;
                                File newFile = File(getUniqueFileName(
                                    ("${dir.path}$fileName")));

                                newFile.createSync();
                                newFile.writeAsBytesSync(image.bytes);

                                final newFile2 = await compressImage(newFile,
                                    requestedSize: (1024 * 1024 * 1));
                                stackLoader = false;
                                if (mounted) {
                                  setState(() {});
                                }
                                Get.back(result: newFile2);
                              }
                            },
                          ),
                          5.hh.spaceVertical,
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget backButton() {
    /// Back Button
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Constants.horizontalPadding,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: Get.back,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 18.ww,
              vertical: 22.hh,
            ),
            child: Text(
              "back".tr,
              style: styleW500S14.copyWith(
                color: ColorRes.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget cropWidget() {
    return SizedBox(
      height: 100.w - (Constants.horizontalPadding * 2),
      width: 100.w - (Constants.horizontalPadding * 2),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: ColorRes.buttonColor.withValues(alpha: 0.7),
            width: 5,
          ),
        ),
        child: CustomImageCrop(
          backgroundColor: Colors.transparent,
          cropPercentage: 1,
          overlayColor: ColorRes.buttonColor.withValues(alpha: 0.7),
          cropController: controller,
          image: FileImage(widget.imageFile),
          shape: CustomCropShape.Circle,
          canRotate: true,
          canMove: true,
          canScale: true,
          forceInsideCropArea: true,
          imageFit: imageRatio > 1
              ? CustomImageFit.fitCropSpace
              : CustomImageFit.fitVisibleSpace,
          customProgressIndicator: const CupertinoActivityIndicator(),
          pathPaint: Paint()
            ..color = Colors.transparent
            ..strokeWidth = 1,
        ),
      ),
    );
  }
}

class CircleThumbShape extends SliderComponentShape {
  final double thumbRadius;

  const CircleThumbShape({
    this.thumbRadius = 6.0,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(thumbRadius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final Canvas canvas = context.canvas;

    final fillPaint = Paint()
      ..color = ColorRes.grey10
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = sliderTheme.thumbColor ?? ColorRes.black
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, thumbRadius, fillPaint);
    canvas.drawCircle(center, thumbRadius, borderPaint);
  }
}
