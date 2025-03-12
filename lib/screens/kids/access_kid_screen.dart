import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_app_button.dart';
import 'package:bps_mobile/screens/kids/add_new_kid/add_new_kid.dart';

class AccessKidScreen extends StatelessWidget {
  const AccessKidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        title: Text(
          "kids".tr,
          style: styleW600S24,
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.ww),
          child: CommonAppButton(
            title: "add_kid".tr,
            onTap: () {
              Get.to(
                () => const AddNewKidScreen(),
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "access_pass".tr,
              style: styleW700S30,
            ),
            Text(
              "share_access_to_your_kid".tr,
              style: styleW400S13,
            ),
            100.hh.spaceVertical,
            Image.asset(
              AssetRes.girlReadingBook,
            )
          ],
        ),
      ),
    );
  }
}
