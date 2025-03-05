import 'package:bps_mobile/screens/auth/model/forgot_pin_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';

class ForgotPinApi {

  static Future<ForgotPinModel?> forgotApiFunction({required String pin})async{

    try{
      ForgotPinModel? forgotPinModel;

      Map<String, dynamic> body = {
        "email": PrefService.getString(PrefKeys.userEmail),
        "typeOfLogin": "email",
        "pin": pin
      };

      final response = await ApiService.putApi(url: EndPoints.changePin,body: body);

      if (response.isNotNull){

        forgotPinModel = forgotPinModelFromJson(response!.body);
        await PrefService.set(PrefKeys.accessToken, forgotPinModel.data?.token ?? "");
      }

      return forgotPinModel;

    }
        catch(e){
          debugPrint("error forgot pin => ${e.toString()}");
        }
    return null;
  }
}