import 'dart:convert';


UserDetailModel userDetailModelFromJson(String str) =>
    UserDetailModel.fromJson(json.decode(str));

String userDetailModelToJson(UserDetailModel data) =>
    json.encode(data.toJson());

class UserDetailModel {
  int? userId;
  String? vaultUserId;
  List<String>? accountIds;

  UserDetailModel({this.userId, this.vaultUserId, this.accountIds});

  UserDetailModel.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    vaultUserId = json['vaultUserId'];
    accountIds = json['accountIds'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['vaultUserId'] = this.vaultUserId;
    data['accountIds'] = this.accountIds;
    return data;
  }
}