import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/receive/receive_controller.dart';

class ReceiveSearchPage extends StatelessWidget {
  const ReceiveSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReceiveController>(
      init: ReceiveController(),
      initState: (_) {},
      builder: (controller) {
        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "select_crypto".tr,
                        style: styleW600S24,
                      ),
                      InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: const SizedBox(
                          height: 25,
                          width: 25,
                          child: Center(
                            child: SvgAsset(
                              imagePath: AssetRes.closeIcon,
                              color: ColorRes.black,
                              height: 15,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "eg. BTC, ETH...",
                      hintStyle: styleW400S16,
                      prefixIcon: SizedBox(
                        height: 22.hh,
                        width: 22.hh,
                        child: const Center(
                          child: SvgAsset(
                            imagePath: AssetRes.searchIcon,
                          ),
                        ),
                      ),
                      fillColor: ColorRes.lightBlue,
                      filled: true,
                      contentPadding: EdgeInsets.zero,
                      border: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: ColorRes.grey13,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      focusedErrorBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: ColorRes.grey13,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.hh,
                ),
                Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final crypto = controller.cryptoList[index];
                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor:
                                Colors.blue.withValues(alpha: 0.25),
                            radius: 12.5,
                            child: Center(child: Text(crypto.name[0])),
                          ),
                          title: Text(
                            crypto.name,
                            style: styleW400S13,
                          ),
                        );
                      },
                      separatorBuilder: (context, index) => const Divider(),
                      itemCount: controller.cryptoList.length,
                    ),
                  );
                })
              ],
            ),
          ),
        );
      },
    );
  }
}
