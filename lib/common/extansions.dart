import 'package:bps_mobile/screens/auth/model/login_with_pin_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../screens/dashboard/trade/model/trade_coin_model.dart';

extension SpaceExtention on num {
  /// Vertical Space
  Widget get spaceVertical => SizedBox(height: toDouble());

  /// Horizontal Space
  Widget get spaceHorizontal => SizedBox(width: toDouble());
}

extension UserModelExtention on UserModel {
  String? get toFullName {
    if ((firstName ?? "").isEmpty && (lastName ?? "").isEmpty) {
      return null;
    }
    return "${firstName ?? ""} ${lastName ?? ""}";
  }

  String? get phoneNoWithCC {
    return "${phoneNoCc ?? ""}-${phoneNo ?? ""}";
  }
}

extension DateFormatExtention on DateTime {
  String? get toDdMmmYyyy {
    try {
      return DateFormat("dd MMM yyyy").format(this);
    } catch (e) {
      return null;
    }
  }
}

extension TradeCoinDataExtention on TradeCoinData {
  String get getPairSlugFormat {
    return (pairSlug ?? "").replaceAll("_", "/");
  }
}
