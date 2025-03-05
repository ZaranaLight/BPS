import 'package:bps_mobile/screens/support/support/model/create_ticket_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';

class SupportChatApi {

  static Future<CreateTicketModel?> sendMgApiSupport({required String message,required String id})async{

    try{
      CreateTicketModel? updateTicketModel;

      final response = await ApiService.putApi(url: "${EndPoints.support}/$id",body: {
        "message" : message
      });

      if(response.isNotNull){
        updateTicketModel = createTicketModelFromJson(response!.body);
      }
      return updateTicketModel;
    }
    catch(e){
      debugPrint("error update support ticket api => ${e.toString()}");
    }
    return null;
  }

  static Future<CreateTicketModel?> getMgApiSupport({required String id})async{

    try{
      CreateTicketModel? updateTicketModel;

      final response = await ApiService.getApi(url: "${EndPoints.support}/$id");

      if(response.isNotNull){
        updateTicketModel = createTicketModelFromJson(response!.body);
      }
      return updateTicketModel;
    }
    catch(e){
      debugPrint("error get chat support ticket api => ${e.toString()}");
    }
    return null;
  }
}