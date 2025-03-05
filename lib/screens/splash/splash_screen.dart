import 'dart:async';

import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  VideoPlayerController? _controller;

  @override
  void initState() {
    Timer(6.seconds, () {
      Get.offAll(() => const LoginScreen());
    });
    _controller = VideoPlayerController.asset(AssetRes.splashVideo)
      ..initialize().then((value) {
        refreshPage();
        _controller?.play();
      });
    super.initState();
  }

  void refreshPage() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorRes.white2,
      body: Builder(
        builder: (context) {
          if (_controller == null || !_controller!.value.isInitialized) {
            return const SmallLoader();
          }
          return AspectRatio(
            aspectRatio: _controller!.value.aspectRatio,
            child: VideoPlayer(_controller!),
          );
        },
      ),
    );
  }
}
