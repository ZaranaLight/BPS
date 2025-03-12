import 'dart:convert';
import 'dart:io';

import 'package:bps_mobile/common/extantion.dart';
import 'package:bps_mobile/main.dart';
import 'package:bps_mobile/screens/auth/model/login_with_pin_model.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

Locale getLanStrToLocale(String lan) {
  if (lan.isEmpty) {
    return const Locale("en", "US");
    // return const Locale("es", "ES");
  }
  String lanCode = lan.split('_').first;
  String countryCode = lan.split('_').last;
  return Locale(lanCode, countryCode);
}

String getLanLocaleToStr(Locale locale) {
  return "${locale.languageCode}_${locale.countryCode}";
}

void hideKeyboard() {
  if (navigatorKey.currentContext == null) {
    return;
  }
  if (FocusScope.of(navigatorKey.currentContext!).hasFocus) {
    FocusScope.of(navigatorKey.currentContext!).requestFocus(FocusNode());
  }
}

bool isSameDate(DateTime? date1, DateTime? date2) {
  if (date1 == null || date2 == null) return false;

  return (date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day);
}

bool isWeekDate(DateTime? date1) {
  if (date1 == null) return false;

  final now = DateTime.now();
  return (date1.year == now.year &&
      date1.month == now.month &&
      date1.day > (now.day - 7));
}

String getDayName(DateTime? dateTime) {
  if (dateTime == null) return "";

  if (isSameDate(dateTime, DateTime.now())) {
    return "Today";
  } else if (isSameDate(
      dateTime, DateTime.now().add(const Duration(days: -1)))) {
    return "Yesterday";
  } else if (isWeekDate(dateTime)) {
    return DateFormat("EEEE").format(dateTime);
  } else {
    return dateTime.formatDateFromDateTime();
  }
}

String getFileName(File file) {
  return basename(file.path);
}

Future<File?> compressImage(File? file, {double? requestedSize}) async {
  if (file == null) {
    return null;
  }
  Directory directory = await getTemporaryDirectory();
  double requiredSize = requestedSize ?? (1024 * 1024 * 5);
  int fileSize = file.lengthSync();
  int quality = ((100 * requiredSize) / fileSize).round();
  var byte = await FlutterImageCompress.compressWithList(
    file.absolute.readAsBytesSync(),
    quality: quality > 100 ? 95 : quality,
    rotate: 0,
  );

  debugPrint(file.lengthSync().toString());

  File result =
      File("${directory.path}/${DateTime.now().microsecondsSinceEpoch}.jpg");

  if (result.existsSync()) {
    await result.delete();
  }
  result.writeAsBytesSync(byte);
  debugPrint(result.lengthSync().toString());

  final size = result.lengthSync();
  debugPrint(size.toString());

  return result;
}

String getUniqueFileName(String filePath) {
  if (File(filePath).existsSync()) {
    String fileName = filePath.split("/").last.split('.').first;
    String ext = filePath.split("/").last.split('.').last;

    List<String> underScoreDivList = fileName.split("_");
    int counter = int.tryParse(
            underScoreDivList.last.replaceAll("(", "").replaceAll(")", "")) ??
        0;
    List<String> folderList = filePath.split("/");
    folderList.removeLast();

    if (counter > 0) {
      underScoreDivList.removeLast();
    }
    String newFileName = "${underScoreDivList.join("_")}_(${counter + 1})";

    return getUniqueFileName('${folderList.join("/")}/$newFileName.$ext');
  } else {
    return filePath;
  }
}

UserModel? get userData {
  try {
    final str = PrefService.getString(PrefKeys.userData);
    if (str.isNotEmpty) {
      return UserModel.fromJson(jsonDecode(str));
    }
  } catch (e) {
    debugPrint(e.toString());
  }
  return null;
}

Future<bool> deleteImageFromCache(String? url) async {
  try {
    if(url == null) return false;
    return await CachedNetworkImage.evictFromCache(url);
  } catch (e) {
    debugPrint(e.toString());
  }
  return false;
}
