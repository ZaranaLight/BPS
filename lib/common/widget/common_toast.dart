import 'dart:io';

import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

void showCustomToast(String msg, {bool? error}) {
  ToastFuture? toastFuture;
  Widget widget() {
    final topSafeArea = Constants.safeArea?.top ?? 0;

    Color toastColor = error == true ? ColorRes.red : ColorRes.green;
    return Column(
      children: [
        /// Space
        SizedBox(height: topSafeArea + 2.hh),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: ColorRes.white.withValues(alpha: 0.3), blurRadius: 30),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                width: 1,
                color: toastColor,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: toastColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SizedBox(
                width: 361.ww,
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(12.ww),
                        child: Row(
                          children: [
                            /// Notification Icon
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(500),
                                color: toastColor,
                              ),
                              padding: EdgeInsets.all(5.ww),
                              child: Icon(
                                error == true ? Icons.close : Icons.check,
                                size: 30,
                                color: ColorRes.white,
                              ),
                            ),

                            /// Space
                            SizedBox(width: 10.ww),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Title
                                  Text(
                                    error == true ? "Alert" : "Success",
                                    style: styleW500S18,
                                  ),

                                  /// Message
                                  Text(
                                    msg,
                                    style: styleW400S13,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: IconButton(
                        onPressed: () {
                          toastFuture?.dismiss();
                        },
                        icon: SvgAsset(
                          imagePath: AssetRes.closeIcon,
                          height: 16.ww,
                          color: ColorRes.grey3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  toastFuture = showToastWidget(
    widget(),
    duration: const Duration(seconds: 3),
    handleTouch: true,
    dismissOtherToast: true,
  );
}

void showErrorMsg(String msg, {BuildContext? context}) {
  showCustomToast(msg, error: true);
  debugPrint("Error: $msg");
}

Future<void> showCatchToast(
    String msg, dynamic exception, StackTrace? stack) async {
  bool isInternetOn = false;
  try {
    final result = await InternetAddress.lookup('example.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      isInternetOn = true;
      debugPrint('connected');
    }
  } on SocketException catch (_) {
    debugPrint('not connected');
  }
  String content = "";
  if (!isInternetOn) {
    content = "Check you Internet connection !";
  } else if (kDebugMode) {
    content = msg;
  } else {
    content = "Something went wrong !";
  }
  showCustomToast(content, error: true);
  debugPrint("Error: $msg");
}

void showSuccessToast(String msg) {
  showCustomToast(msg);
}