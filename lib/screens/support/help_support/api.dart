import 'package:bps_mobile/screens/support/support/model/create_ticket_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';

class HelpSupportApi {

  static Future<CreateTicketModel?> createTicketApiFunction({required String message,required String requestType,required String status})async {

    try{
      CreateTicketModel? createTicketModel;

      final response = await ApiService.postApi(url: EndPoints.support,body: {
        "message" : message,
        "requestType": requestType,
        "priorityStatus": status,
      });

      if(response.isNotNull){
        createTicketModel = createTicketModelFromJson(response!.body);
      }
       return createTicketModel;
    }
        catch(e){
          debugPrint("error create ticket api => ${e.toString()}");
        }
    return null;
  }
}