import 'dart:ui';

import 'package:bps_mobile/common/methods.dart';

class LocaleModel {
  String? languageName;
  Locale? locale;

  LocaleModel({this.languageName, this.locale});

  @override
  bool operator ==(Object other) {
    if (other is LocaleModel && locale != null && other.locale != null) {
      return (getLanLocaleToStr(other.locale!) == getLanLocaleToStr(locale!));
    }
    return false;
  }

  @override
  int get hashCode {
    return locale == null ? 0 : getLanLocaleToStr(locale!).hashCode;
  }
}
