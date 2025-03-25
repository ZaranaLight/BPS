// To parse this JSON data, do
//
//     final kidsModel = kidsModelFromJson(jsonString);

import 'dart:convert';

KidsModel kidsModelFromJson(String str) => KidsModel.fromJson(json.decode(str));

String kidsModelToJson(KidsModel data) => json.encode(data.toJson());

class KidsModel {
  final int? total;
  final int? totalPages;
  final int? page;
  final int? pageSize;
  final List<KidsData>? data;

  KidsModel({
    this.total,
    this.totalPages,
    this.page,
    this.pageSize,
    this.data,
  });

  KidsModel copyWith({
    int? total,
    int? totalPages,
    int? page,
    int? pageSize,
    List<KidsData>? data,
  }) =>
      KidsModel(
        total: total ?? this.total,
        totalPages: totalPages ?? this.totalPages,
        page: page ?? this.page,
        pageSize: pageSize ?? this.pageSize,
        data: data ?? this.data,
      );

  factory KidsModel.fromJson(Map<String, dynamic> json) => KidsModel(
    total: json["total"],
    totalPages: json["totalPages"],
    page: json["page"],
    pageSize: json["pageSize"],
    data: json["data"] == null ? [] : List<KidsData>.from(json["data"]!.map((x) => KidsData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "totalPages": totalPages,
    "page": page,
    "pageSize": pageSize,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class KidsData {
  final int? id;
  final int? userId;
  final int? parentId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final DateTime? dob;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  KidsData({
    this.id,
    this.userId,
    this.parentId,
    this.firstName,
    this.lastName,
    this.email,
    this.dob,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  KidsData copyWith({
    int? id,
    int? userId,
    int? parentId,
    String? firstName,
    String? lastName,
    String? email,
    DateTime? dob,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      KidsData(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        parentId: parentId ?? this.parentId,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        email: email ?? this.email,
        dob: dob ?? this.dob,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory KidsData.fromJson(Map<String, dynamic> json) => KidsData(
    id: json["id"],
    userId: json["userId"],
    parentId: json["parentId"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    email: json["email"],
    dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
    status: json["status"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "userId": userId,
    "parentId": parentId,
    "firstName": firstName,
    "lastName": lastName,
    "email": email,
    "dob": "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
    "status": status,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };
}
