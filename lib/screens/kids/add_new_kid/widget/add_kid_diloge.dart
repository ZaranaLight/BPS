// import 'dart:ui';
// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:bps_mobile/common/styles.dart';
// import 'package:bps_mobile/utils/color_res.dart';
// import 'package:bps_mobile/common/extansions.dart';
// import 'package:bps_mobile/common/widget/sizer.dart';
// import 'package:bps_mobile/common/widget/common_app_button.dart';
// import 'package:bps_mobile/screens/kids/kids_access/kid_access_pass_screen.dart';
//
// class AddKidDialog {
//   static Future<void> show() async {
//     await Get.dialog(
//       BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
//         child: Dialog(
//           insetPadding: EdgeInsets.symmetric(horizontal: 20.ww),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(21),
//           ),
//           child: Container(
//             width: 100.w,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(21),
//               color: ColorRes.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: ColorRes.black.withValues(alpha: 0.35),
//                   offset: const Offset(0, 3.57),
//                   blurRadius: 17,
//                 ),
//               ],
//             ),
//             padding: EdgeInsets.symmetric(horizontal: 18.ww),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 /// Space
//                 31.hh.spaceVertical,
//
//                 /// Title
//                 Text(
//                   "add".tr,
//                   style: styleW500S25.copyWith(
//                     color: ColorRes.buttonColor,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//
//                 /// Content Text
//                 Text(
//                   "are_you_sure_you_want_to_add_kid".tr,
//                   style: styleW400S14.copyWith(
//                     color: ColorRes.grey6,
//                   ),
//                 ),
//
//                 /// Space
//                 21.hh.spaceVertical,
//
//                 Row(
//                   children: [
//                     Expanded(
//                       child: CommonAppButton(
//                         height: 47,
//                         title: "Yes, Add".tr,
//                         padding: EdgeInsets.zero,
//                         bgColor: ColorRes.buttonColor,
//                         onTap: () {
//
//                           // Get.back();
//                           // Future.delayed(const Duration(milliseconds: 200), () {
//                           //   Get.to(() => const KidAccessPassScreen());
//                           // });
//                         },
//                       ),
//                     ),
//
//                     /// Space
//                     24.ww.spaceHorizontal,
//                     Expanded(
//                       child: OutlineAppButton(
//                         height: 47,
//                         title: "No",
//                         padding: EdgeInsets.zero,
//                         onTap: () {
//                           Get.back();
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 /// Space
//                 30.hh.spaceVertical,
//               ],
//             ),
//           ),
//         ),
//       ),
//       barrierColor: ColorRes.black3.withValues(alpha: 0.29),
//     );
//   }
// }
