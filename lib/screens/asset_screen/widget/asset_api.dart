import 'dart:convert';

List<BalanceApiModel> balanceApiModelFromJson(String str) => List<BalanceApiModel>.from(json.decode(str).map((x) => BalanceApiModel.fromJson(x)));

String balanceApiModelToJson(List<BalanceApiModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class BalanceApiModel {
  String? account;
  int? balance;
  String? currency;
  DateTime? lastUpdated;

  BalanceApiModel({
    this.account,
    this.balance,
    this.currency,
    this.lastUpdated,
  });

  factory BalanceApiModel.fromJson(Map<String, dynamic> json) => BalanceApiModel(
    account: json["account"],
    balance: json["balance"],
    currency: json["currency"],
    lastUpdated: json["lastUpdated"] == null ? null : DateTime.parse(json["lastUpdated"]),
  );

  Map<String, dynamic> toJson() => {
    "account": account,
    "balance": balance,
    "currency": currency,
    "lastUpdated": lastUpdated?.toIso8601String(),
  };
}
