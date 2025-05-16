import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/screens/kids/kids_access/api.dart';
import 'package:bps_mobile/screens/kids/kids_access/model/kids_model.dart';
import 'package:get/get.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:bps_mobile/utils/asset_res.dart';

import '../../../common/methods.dart';
import '../../dashboard/profile/api.dart';

class KidsAccessController extends GetxController {
  int currentTab = 0;
  bool loader = false;
  bool kidsApiCalling = false;
  KidsModel? kidsModel;

  @override
  void onInit() {
    checkKycStatus();
    super.onInit();
  }

  void checkKycStatus()async{
    if(userData?.isKycVerified == false){
      loader = true;
      update(["kids"]);
      await ProfileApi.checkKycDoc();
      await getKidsList(showLoader: true, resetData: true);
      loader = false;
      update(["kids"]);
    }
  }

  void onTabChanged(int newTab) {
    currentTab = newTab;
    kidsModel = null;
    update(['kids']);
    getKidsList(showLoader: true, resetData: true);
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

  Future<void> getKidsList({
    bool showLoader = false,
    bool resetData = false,
  }) async {
    try {
      if (kidsApiCalling) return;
      kidsApiCalling = true;
      if (showLoader) {
        loader = true;
        update(["kids"]);
      }
      final int currentPage = kidsModel?.page ?? 1;

      final model = await KidsAccessApi.getKidsList(
        page: resetData ? 1 : currentPage + 1,
        isPendingStatus: currentTab == 1,
      );
      if (model != null) {
        if (resetData || kidsModel == null) {
          kidsModel = model.copyWith();
        } else {
          final List<KidsData> oldDataList = List.from(kidsModel?.data ?? []);
          kidsModel = model.copyWith(
            data: List.from(oldDataList + (model.data ?? [])),
          );
        }
      }

    } catch (exception, stack) {
      showCatchToast(exception.toString(), exception, stack);
    }
    loader = false;
    kidsApiCalling = false;
    update(["kids"]);
  }
}
