import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/model/locale_model.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/common/widget/red_alert_dialog.dart';
import 'package:bps_mobile/screens/auth/login/login_screen.dart';
import 'package:bps_mobile/screens/dashboard/profile/api.dart';
import 'package:bps_mobile/screens/dashboard/profile/profile_detail/profile_detail_screen.dart';
import 'package:bps_mobile/screens/dashboard/profile/widget/language_dialog.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_idensic_mobile_sdk_plugin/flutter_idensic_mobile_sdk_plugin.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  bool loader = false;

  List<LocaleModel> get language => [
        LocaleModel(
          // languageName: "english".tr,
          languageName: "English",
          locale: const Locale("en", "US"),
        ),
        LocaleModel(
          // languageName: "spanish".tr,
          languageName: "Spanish",
          locale: const Locale("es", "ES"),
        ),
      ];

  void kycOnTap() {
/*    if(!PrefService.getBool(PrefKeys.isKYCVerified) && (PrefService.getString(PrefKeys.kycStatus) == "REJECT")){
      Get.back();
      Get.to(() => const VerifyYourIdentityScreen());
    }else if((PrefService.getString(PrefKeys.kycStatus) == "DEFAULT")){
      Get.back();
      Get.to(() => const VerifyYourIdentityScreen());
    }
    else if(PrefService.getString(PrefKeys.kycStatus) == "PENDING"){
      showCustomToast("Your KYC Confirmation is pending");
    }
    else if(PrefService.getString(PrefKeys.kycStatus) == "APPROVE"){
      showCustomToast("Your Documents are approved");
    }*/

    // open SumSub sdk for auth
    if (userData?.role == "KID") {
      showErrorMsg("you_are_not_eligible_to_proceed_with_KYC".tr);
    } else if (userData?.isKycVerified != true) {
      launchSamSubSdk();
    } else {
      showSuccessToast("your_kyc_process_is_already_completed".tr);
    }
  }

  void launchSamSubSdk() async {
    if (loader == true) {
      return;
    }

    loader = true;
    update(["profile"]);
    String? accessToken = await ProfileApi.sumSubTokenApi();
    // String? accessToken = "_act-sbx-jwt-eyJhbGciOiJub25lIn0.eyJqdGkiOiJfYWN0LXNieC02ZjJlMWJhMC0wMDAzLTQ3MmEtOWM4ZS1jM2EzZGZmYTliMzMtdjIiLCJ1cmwiOiJodHRwczovL2FwaS5zdW1zdWIuY29tIn0.-v2";
    loader = false;
    update(["profile"]);

    onTokenExpiration() async {
      // call your backend to fetch a new access token (this is just an example)
      return Future<String?>.delayed(const Duration(seconds: 10), () async {
        return null;
      });
    }

    onStatusChanged(
        SNSMobileSDKStatus newStatus, SNSMobileSDKStatus prevStatus) {
      debugPrint("The SDK status was changed: $prevStatus -> $newStatus");
    }

    final snsMobileSDK = SNSMobileSDK.init(accessToken, onTokenExpiration)
        .withHandlers(
            // optional handlers
            onStatusChanged: onStatusChanged)
        .withDebug(true) // set debug mode if required
        .withLocale(const Locale(
            "en")) // optional, for cases when you need to override the system locale
        .build();

    final SNSMobileSDKResult result = await snsMobileSDK.launch();

    if (result.success == true) {
      await ProfileApi.checkKycDoc();
    }
    debugPrint("Completed with result: $result");
  }

  Future<void> onProfileTap() async {
    await Get.to(() => const ProfileDetailScreen());
    update(["profile"]);
  }

  Future<void> onDeleteAccTap() async {
    final result = await openRedAlertDialog(
      title: "delete_account".tr,
      contentText: "delete_account_alert_text".tr,
      yesBtnText: "yes_delete".tr,
    );

    if (result) {
      try {
        loader = true;
        update(["profile"]);

        final result = await ProfileApi.deleteAccount();
        if (result) {
          logoutUser();
        }
      } catch (e, stack) {
        showCatchToast(e.toString(), e, stack);
      }
      loader = false;
      update(["profile"]);
    }
  }

  void logoutUser() {
    PrefService.clear();
    Get.offAll(() => const LoginScreen());
  }

  void onChangeLanguageTap() {
    Get.dialog(
      const LanguageDialog(),
      barrierDismissible: true,
      barrierColor: ColorRes.black.withValues(alpha: 0.25),
    );
  }

  Future<void> onLanguageChange(LocaleModel model) async {
    if (model.locale != null) {
      await Get.updateLocale(model.locale!);
      await PrefService.set(
        PrefKeys.localLanguage,
        getLanLocaleToStr(model.locale!),
      );
      update(['profile', 'language_dialog']);
    }
  }
}
