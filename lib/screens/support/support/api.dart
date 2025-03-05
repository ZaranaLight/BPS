import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';
import 'package:bps_mobile/service/api_service.dart';
import 'package:bps_mobile/utils/end_point.dart';
import 'package:flutter/material.dart';
import 'package:bps_mobile/common/extantion.dart';

class SupportApi {
  
  static Future<SupportTicketModel?> getAllTicketApi({required String pageNumber, required String pageLimit})async{
    
    try{
      SupportTicketModel? supportTicketModel;

      final response = await ApiService.postApi(url: EndPoints.supports,body: {
        // "filter": {},
        "page" : pageNumber,
        "limit" : pageLimit,
      });

      if(response.isNotNull){
        supportTicketModel = supportTicketModelFromJson(response!.body);
      }

      return supportTicketModel;
    }
        catch(e){
          debugPrint("error get all support ticket api => ${e.toString()}");
        }
        return null;
  }
}