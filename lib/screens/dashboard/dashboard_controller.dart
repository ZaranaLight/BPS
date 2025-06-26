import 'package:bps_mobile/screens/kids/access_kid_screen.dart';
import 'package:bps_mobile/screens/kids/kids_access/kid_access_pass_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  int currentPage = 0;
  bool isMoreShitOpen = false;
  late DraggableScrollableController draggableScrollableController;

  @override
  void onInit() {
    draggableScrollableController = DraggableScrollableController()
      ..addListener(() {
        bool flag = draggableScrollableController.pixels >= 5;
        if (flag != isMoreShitOpen) {
          isMoreShitOpen = flag;
          update(['dashboard']);
        }
      });
    super.onInit();
  }

  void onBottomBarChange(int index) {
    if (index == 4) {
      if (!isMoreShitOpen) {
        openMoreShit();
      } else {
        minimizeMoreSheet();
      }
    } else {
      minimizeMoreSheet();
      currentPage = index;
    }
    update(['dashboard']);
  }

  Future<void> openMoreShit() async {
    draggableScrollableController.animateTo(
      1,
      duration: 200.milliseconds,
      curve: Curves.linear,
    );

    isMoreShitOpen = false;
    update(['dashboard']);
  }

  void minimizeMoreSheet() {
    draggableScrollableController.animateTo(
      0,
      duration: 200.milliseconds,
      curve: Curves.easeIn,
    );
  }

  void onSmartCardSelect() {}

  void onBusinessSelect() {}

  void onKidsSelect() {
    Get.to(
      () => const KidAccessPassScreen(),
      // () => const AccessKidScreen(),
    );
  }

}
