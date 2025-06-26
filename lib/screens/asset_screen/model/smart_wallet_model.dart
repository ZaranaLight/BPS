import 'dart:convert';

SmartWalletModel smartWalletModelFromJson(String str) =>
    SmartWalletModel.fromJson(json.decode(str));

String smartWalletModelToJson(SmartWalletModel data) =>
    json.encode(data.toJson());

class SmartWalletModel {
  List<Balances>? balances;
  double? total;

  SmartWalletModel({this.balances, this.total});

  SmartWalletModel.fromJson(Map<String, dynamic> json) {
    if (json['balances'] != null) {
      balances = <Balances>[];
      json['balances'].forEach((v) {
        balances!.add(new Balances.fromJson(v));
      });
    }
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.balances != null) {
      data['balances'] = this.balances!.map((v) => v.toJson()).toList();
    }
    data['total'] = this.total;
    return data;
  }
}

class Balances {
  String? account;
  double? balance;
  String? currency;
  String? lastUpdated;

  Balances({this.account, this.balance, this.currency, this.lastUpdated});

  Balances.fromJson(Map<String, dynamic> json) {
    account = json['account'];
    balance = json['balance'];
    currency = json['currency'];
    lastUpdated = json['lastUpdated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['account'] = this.account;
    data['balance'] = this.balance;
    data['currency'] = this.currency;
    data['lastUpdated'] = this.lastUpdated;
    return data;
  }
}
//
// class SmartWalletModel {
//   String? status;
//   String? message;
//   Data? data;
//
//   SmartWalletModel({this.status, this.message, this.data});
//
//   SmartWalletModel.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['status'] = this.status;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   List<Balances>? balances;
//   double? total;
//
//   Data({this.balances, this.total});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     if (json['balances'] != null) {
//       balances = <Balances>[];
//       json['balances'].forEach((v) {
//         balances!.add(new Balances.fromJson(v));
//       });
//     }
//     total = json['total'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.balances != null) {
//       data['balances'] = this.balances!.map((v) => v.toJson()).toList();
//     }
//     data['total'] = this.total;
//     return data;
//   }
// }
//
// class Balances {
//   String? account;
//   double? balance;
//   String? currency;
//   String? lastUpdated;
//
//   Balances({this.account, this.balance, this.currency, this.lastUpdated});
//
//   Balances.fromJson(Map<String, dynamic> json) {
//     account = json['account'];
//     balance = json['balance'];
//     currency = json['currency'];
//     lastUpdated = json['lastUpdated'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['account'] = this.account;
//     data['balance'] = this.balance;
//     data['currency'] = this.currency;
//     data['lastUpdated'] = this.lastUpdated;
//     return data;
//   }
// }
