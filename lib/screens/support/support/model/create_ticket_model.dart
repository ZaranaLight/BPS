import 'dart:convert';

import 'package:bps_mobile/screens/support/support/model/ticket_list_model.dart';

CreateTicketModel createTicketModelFromJson(String str) => CreateTicketModel.fromJson(json.decode(str));

String createTicketModelToJson(CreateTicketModel data) => json.encode(data.toJson());

class CreateTicketModel {
  String? status;
  String? message;
  CreateTicketData? data;

  CreateTicketModel({
    this.status,
    this.message,
    this.data,
  });

  factory CreateTicketModel.fromJson(Map<String, dynamic> json) => CreateTicketModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : CreateTicketData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class CreateTicketData {
  bool? isActive;
  bool? isDeleted;
  String? createdBy;
  int? id;
  String? message;
  List<TicketDetailData>? data;
  int? userId;
  String? status;
  DateTime? updatedAt;
  DateTime? createdAt;
  dynamic updatedBy;
  dynamic comment;

  CreateTicketData({
    this.isActive,
    this.isDeleted,
    this.createdBy,
    this.id,
    this.message,
    this.data,
    this.userId,
    this.status,
    this.updatedAt,
    this.createdAt,
    this.updatedBy,
    this.comment,
  });

  factory CreateTicketData.fromJson(Map<String, dynamic> json) => CreateTicketData(
    isActive: json["isActive"],
    isDeleted: json["isDeleted"],
    createdBy: json["createdBy"],
    id: json["id"],
    message: json["message"],
    data: json["data"] == null ? [] : List<TicketDetailData>.from(json["data"]!.map((x) => TicketDetailData.fromJson(x))),
    userId: json["userId"],
    status: json["status"],
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedBy: json["updatedBy"],
    comment: json["comment"],
  );

  Map<String, dynamic> toJson() => {
    "isActive": isActive,
    "isDeleted": isDeleted,
    "createdBy": createdBy,
    "id": id,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "userId": userId,
    "status": status,
    "updatedAt": updatedAt?.toIso8601String(),
    "createdAt": createdAt?.toIso8601String(),
    "updatedBy": updatedBy,
    "comment": comment,
  };
}
