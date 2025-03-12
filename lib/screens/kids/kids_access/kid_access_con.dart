import 'package:get/get.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/asset_res.dart';

class KidsAccessController extends GetxController {
  bool tab = false;

  void onTabChanged({required bool value}) {
    tab = value;
    update(['kids']);
  }

  List imgs = [
    AssetRes.stackedCard,
    AssetRes.kidsCardImage1,
  ];

  final List<Map<String, dynamic>> cards = [
    {
      'color': ColorRes.white,
      'cardType': 'Mastercard',
      'number': '**** 6098',
    },
    {
      'color': ColorRes.lightBlue2,
      'cardType': 'Visa',
      'number': '**** 5941',
    },
    {
      'color': ColorRes.lightBlue3,
      'cardType': 'Rupay',
      'number': '**** 1649',
    },
  ];
}
