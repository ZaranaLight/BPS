import 'dart:convert';

SupportTicketModel supportTicketModelFromJson(String str) => SupportTicketModel.fromJson(json.decode(str));

String supportTicketModelToJson(SupportTicketModel data) => json.encode(data.toJson());

class SupportTicketModel {
  String? status;
  String? message;
  SupportTicketData? data;

  SupportTicketModel({
    this.status,
    this.message,
    this.data,
  });

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) => SupportTicketModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : SupportTicketData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class SupportTicketData {
  List<TicketData>? data;
  Paginator? paginator;

  SupportTicketData({
    this.data,
    this.paginator,
  });

  factory SupportTicketData.fromJson(Map<String, dynamic> json) => SupportTicketData(
    data: json["data"] == null ? [] : List<TicketData>.from(json["data"]!.map((x) => TicketData.fromJson(x))),
    paginator: json["paginator"] == null ? null : Paginator.fromJson(json["paginator"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "paginator": paginator?.toJson(),
  };
}

class TicketData {
  int? id;
  String? message;
  int? userId;
  List<TicketDetailData>? data;
  String? status;
  bool? isActive;
  bool? isDeleted;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? createdBy;
  dynamic updatedBy;
  dynamic comment;

  TicketData({
    this.id,
    this.message,
    this.userId,
    this.data,
    this.status,
    this.isActive,
    this.isDeleted,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
    this.comment,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) => TicketData(
    id: json["id"],
    message: json["message"],
    userId: json["userId"],
    data: json["data"] == null ? [] : List<TicketDetailData>.from(json["data"]!.map((x) => TicketDetailData.fromJson(x))),
    status: json["status"],
    isActive: json["isActive"],
    isDeleted: json["isDeleted"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    createdBy: json["createdBy"],
    updatedBy: json["updatedBy"],
    comment: json["comment"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "message": message,
    "userId": userId,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "status": status,
    "isActive": isActive,
    "isDeleted": isDeleted,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "createdBy": createdBy,
    "updatedBy": updatedBy,
    "comment": comment,
  };
}

class  TicketDetailData{
  String? message;
  String? by;
  DateTime? time;

  TicketDetailData({
    this.message,
    this.by,
    this.time,
  });

  factory TicketDetailData.fromJson(Map<String, dynamic> json) => TicketDetailData(
    message: json["message"],
    by: json["by"],
    time: json["time"] == null ? null : DateTime.parse(json["time"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "by": by,
    "time": time?.toIso8601String(),
  };
}

class Paginator {
  int? itemCount;
  String? perPage;
  int? pageCount;
  String? currentPage;

  Paginator({
    this.itemCount,
    this.perPage,
    this.pageCount,
    this.currentPage,
  });

  factory Paginator.fromJson(Map<String, dynamic> json) => Paginator(
    itemCount: json["itemCount"],
    perPage: json["perPage"],
    pageCount: json["pageCount"],
    currentPage: json["currentPage"],
  );

  Map<String, dynamic> toJson() => {
    "itemCount": itemCount,
    "perPage": perPage,
    "pageCount": pageCount,
    "currentPage": currentPage,
  };
}
