import 'package:bps_mobile/utils/launguages/english.dart';
import 'package:get/get.dart';

import 'launguages/spanish.dart';

class AppLocalization extends Translations {
  @override
  Map<String, Map<String, String>> get keys {
    return {
      'en_US': enUs,
      'es_ES': esES,
    };
  }
}
