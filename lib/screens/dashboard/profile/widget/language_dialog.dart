import 'dart:ui';

import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/model/locale_model.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_controller.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageDialog extends StatelessWidget {
  const LanguageDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      id: 'language_dialog',
      builder: (controller) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: EdgeInsets.symmetric(horizontal: 35.ww),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: ColorRes.white,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),
                    blurRadius: 8,
                    color: ColorRes.black.withValues(alpha: 0.15),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(0, 35.ww, 0, 30.ww),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Title
                    Text("${"Languages"}:", style: styleW500S16),
                    // Text("${"languages".tr}:", style: styleW500S16),

                    /// Space
                    SizedBox(height: 25.ww),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: controller.language.length,
                      itemBuilder: (con, index) {
                        final model = controller.language[index];
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => controller.onLanguageChange(model),
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 15.ww),
                              child: Center(
                                child: Row(
                                  children: [
                                    /// Space
                                    SizedBox(width: 90.ww),

                                    AnimatedContainer(
                                      duration: 300.milliseconds,
                                      height: 14,
                                      width: 14,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: model ==
                                                LocaleModel(
                                                  locale: getLanStrToLocale(
                                                    PrefService.getString(
                                                      PrefKeys.localLanguage,
                                                    ),
                                                  ),
                                                )
                                            ? ColorRes.black
                                            : ColorRes.white,
                                        border: Border.all(
                                          color: ColorRes.black,
                                          width: 2,
                                        ),
                                      ),
                                    ),

                                    /// Space
                                    SizedBox(width: 20.ww),

                                    Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Text(
                                        model.languageName ?? '',
                                        style: styleW400S15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
