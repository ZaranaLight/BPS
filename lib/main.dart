import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/screens/kids/access_kid_screen.dart';
import 'package:bps_mobile/screens/kids/kids_access/kid_access_pass_screen.dart';
import 'package:bps_mobile/screens/splash/splash_screen.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/app_localization.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/constants.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await PrefService.init();
    await Future.delayed(1.seconds);
  } catch (e) {
    debugPrint(e.toString());
  }
  runApp(const MyApp());
}

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    Constants.safeArea = MediaQuery.of(context).padding;
    return GestureDetector(
      onTap: hideKeyboard,
      child: OKToast(
        child: GetMaterialApp(
          title: 'BPS trading',
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          locale:
              getLanStrToLocale(PrefService.getString(PrefKeys.localLanguage)),
          translations: AppLocalization(),
          theme: ThemeData(
            // colorScheme: const ColorScheme.dark().copyWith(
            //   primary: ColorRes.buttonColor,
            //   secondary: ColorRes.black2,
            // ),
            scaffoldBackgroundColor: ColorRes.white,
            fontFamily: AssetRes.outfit,
            colorSchemeSeed: ColorRes.buttonColor,
          ),
          fallbackLocale: const Locale('en', 'US'),
          // home: const SplashScreen(),
          home: kDebugMode ? const AccessKidScreen() : const SplashScreen(),
        ),
      ),
    );
  }
}
