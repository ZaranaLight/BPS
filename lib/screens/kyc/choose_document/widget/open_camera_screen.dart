import 'dart:io';

import 'package:bps_mobile/package/flutter_camera_overlay/flutter_camera_overlay.dart';
import 'package:bps_mobile/package/flutter_camera_overlay/model.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OpenCameraScreen extends StatelessWidget {
  const OpenCameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OverlayFormat format = OverlayFormat.cardID1;
    return Scaffold(
      backgroundColor: ColorRes.black,
      body: FutureBuilder<List<CameraDescription>?>(
        future: availableCameras(),
        builder: (con, snapshot) {
          if (snapshot.hasData) {
            if (snapshot.data == null) {
              return const Align(
                alignment: Alignment.center,
                child: Text(
                  'No camera found',
                  style: TextStyle(color: Colors.black),
                ),
              );
            }
            return CameraOverlay(
              snapshot.data!.first,
              CardOverlay.byFormat(format),
              (File file) {
                Get.back(result: file);
              },
            );
          } else {
            return const Align(
                alignment: Alignment.center,
                child: Text(
                  'please set your document',
                  style: TextStyle(color: Colors.black),
                ));
          }
        },
      ),
    );
  }
}
