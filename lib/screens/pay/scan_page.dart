import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/screens/pay/pay_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScanPage extends StatefulWidget {
  const QRScanPage({super.key});

  @override
  State<QRScanPage> createState() => _QRScanPageState();
}

class _QRScanPageState extends State<QRScanPage> {
  late MobileScannerController scanController;

  @override
  void initState() {
    scanController = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
    );
    super.initState();
  }

  @override
  void dispose() {
    scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: PayController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.grey[800],
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(
                        "scan_qr".tr,
                        style: styleW600S24.copyWith(color: ColorRes.white),
                      ),
                      const Spacer(),
                      TextButton(
                          onPressed: () {
                            Get.back();
                          },
                          child: Text(
                            "back".tr,
                            style: styleW400S16.copyWith(color: ColorRes.white),
                          ))
                    ],
                  ),
                ),
                // QR Scanner Placeholder
                Expanded(
                  child: Stack(
                    children: [
                      MobileScanner(
                        controller: scanController,
                        onDetect: (barcodes) {
                          controller.address =
                              barcodes.barcodes.first.rawValue ?? '';
                          controller.update();
                          Get.back();
                        },
                      ),
                      const Center(
                        child: SvgAsset(imagePath: AssetRes.crossHair),
                      )
                    ],
                  ),
                ),
                // Upload QR Photo Button
                Column(
                  children: [
                    const Icon(
                      Icons.image_outlined,
                      size: 50,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "upload_qr".tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const SizedBox(),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
