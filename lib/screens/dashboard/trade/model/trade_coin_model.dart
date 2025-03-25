import 'dart:convert';

TradeCoinModel tradeCoinModelFromJson(String str) =>
    TradeCoinModel.fromJson(json.decode(str));

String tradeCoinModelToJson(TradeCoinModel data) => json.encode(data.toJson());

class TradeCoinModel {
  int? total;
  int? totalPages;
  int? page;
  int? pageSize;
  List<TradeCoinData>? data;

  TradeCoinModel({
    this.total,
    this.totalPages,
    this.page,
    this.pageSize,
    this.data,
  });

  TradeCoinModel copyWith({
    int? total,
    int? totalPages,
    int? page,
    int? pageSize,
    List<TradeCoinData>? data,
  }) =>
      TradeCoinModel(
        total: total ?? this.total,
        totalPages: totalPages ?? this.totalPages,
        page: page ?? this.page,
        pageSize: pageSize ?? this.pageSize,
        data: data ?? this.data,
      );

  factory TradeCoinModel.fromJson(Map<String, dynamic> json) => TradeCoinModel(
        total: json["total"],
        totalPages: json["totalPages"],
        page: json["page"],
        pageSize: json["pageSize"],
        data: json["data"] == null
            ? []
            : List<TradeCoinData>.from(
                json["data"]!.map((x) => TradeCoinData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "totalPages": totalPages,
        "page": page,
        "pageSize": pageSize,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class TradeCoinData {
  final int? id;
  final String? baseCurrencySlug;
  final String? baseCurrencyShortName;
  final String? baseCurrencyType;
  final int? baseCurrencyDecimals;
  final String? baseCurrencyIconUrl;
  final int? baseCurrencyTotalsPrecision;
  final int? baseCurrencyRoundingPrecision;
  final String? baseCurrencyEurPrice;
  final String? quoteCurrencySlug;
  final String? quoteCurrencyShortName;
  final String? quoteCurrencyType;
  final int? quoteCurrencyDecimals;
  final String? quoteCurrencyIconUrl;
  final int? quoteCurrencyTotalsPrecision;
  final int? quoteCurrencyRoundingPrecision;
  final String? quoteCurrencyEurPrice;
  final String? pairSlug;
  final bool? status;
  final double? price;
  final dynamic change24H;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool? isFav;

  TradeCoinData({
    this.id,
    this.baseCurrencySlug,
    this.baseCurrencyShortName,
    this.baseCurrencyType,
    this.baseCurrencyDecimals,
    this.baseCurrencyIconUrl,
    this.baseCurrencyTotalsPrecision,
    this.baseCurrencyRoundingPrecision,
    this.baseCurrencyEurPrice,
    this.quoteCurrencySlug,
    this.quoteCurrencyShortName,
    this.quoteCurrencyType,
    this.quoteCurrencyDecimals,
    this.quoteCurrencyIconUrl,
    this.quoteCurrencyTotalsPrecision,
    this.quoteCurrencyRoundingPrecision,
    this.quoteCurrencyEurPrice,
    this.pairSlug,
    this.status,
    this.price,
    this.change24H,
    this.createdAt,
    this.updatedAt,
    this.isFav,
  });

  TradeCoinData copyWith({
    int? id,
    String? baseCurrencySlug,
    String? baseCurrencyShortName,
    String? baseCurrencyType,
    int? baseCurrencyDecimals,
    String? baseCurrencyIconUrl,
    int? baseCurrencyTotalsPrecision,
    int? baseCurrencyRoundingPrecision,
    String? baseCurrencyEurPrice,
    String? quoteCurrencySlug,
    String? quoteCurrencyShortName,
    String? quoteCurrencyType,
    int? quoteCurrencyDecimals,
    String? quoteCurrencyIconUrl,
    int? quoteCurrencyTotalsPrecision,
    int? quoteCurrencyRoundingPrecision,
    String? quoteCurrencyEurPrice,
    String? pairSlug,
    bool? status,
    double? price,
    dynamic change24H,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isFav,
  }) =>
      TradeCoinData(
        id: id ?? this.id,
        baseCurrencySlug: baseCurrencySlug ?? this.baseCurrencySlug,
        baseCurrencyShortName:
            baseCurrencyShortName ?? this.baseCurrencyShortName,
        baseCurrencyType: baseCurrencyType ?? this.baseCurrencyType,
        baseCurrencyDecimals: baseCurrencyDecimals ?? this.baseCurrencyDecimals,
        baseCurrencyIconUrl: baseCurrencyIconUrl ?? this.baseCurrencyIconUrl,
        baseCurrencyTotalsPrecision:
            baseCurrencyTotalsPrecision ?? this.baseCurrencyTotalsPrecision,
        baseCurrencyRoundingPrecision:
            baseCurrencyRoundingPrecision ?? this.baseCurrencyRoundingPrecision,
        baseCurrencyEurPrice: baseCurrencyEurPrice ?? this.baseCurrencyEurPrice,
        quoteCurrencySlug: quoteCurrencySlug ?? this.quoteCurrencySlug,
        quoteCurrencyShortName:
            quoteCurrencyShortName ?? this.quoteCurrencyShortName,
        quoteCurrencyType: quoteCurrencyType ?? this.quoteCurrencyType,
        quoteCurrencyDecimals:
            quoteCurrencyDecimals ?? this.quoteCurrencyDecimals,
        quoteCurrencyIconUrl: quoteCurrencyIconUrl ?? this.quoteCurrencyIconUrl,
        quoteCurrencyTotalsPrecision:
            quoteCurrencyTotalsPrecision ?? this.quoteCurrencyTotalsPrecision,
        quoteCurrencyRoundingPrecision: quoteCurrencyRoundingPrecision ??
            this.quoteCurrencyRoundingPrecision,
        quoteCurrencyEurPrice:
            quoteCurrencyEurPrice ?? this.quoteCurrencyEurPrice,
        pairSlug: pairSlug ?? this.pairSlug,
        status: status ?? this.status,
        price: price ?? this.price,
        change24H: change24H ?? this.change24H,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        isFav: isFav ?? this.isFav,
      );

  factory TradeCoinData.fromJson(Map<String, dynamic> json) => TradeCoinData(
        id: json["id"],
        baseCurrencySlug: json["baseCurrencySlug"],
        baseCurrencyShortName: json["baseCurrencyShortName"],
        baseCurrencyType: json["baseCurrencyType"],
        baseCurrencyDecimals: json["baseCurrencyDecimals"],
        baseCurrencyIconUrl: json["baseCurrencyIconUrl"],
        baseCurrencyTotalsPrecision: json["baseCurrencyTotalsPrecision"],
        baseCurrencyRoundingPrecision: json["baseCurrencyRoundingPrecision"],
        baseCurrencyEurPrice: json["baseCurrencyEurPrice"],
        quoteCurrencySlug: json["quoteCurrencySlug"],
        quoteCurrencyShortName: json["quoteCurrencyShortName"],
        quoteCurrencyType: json["quoteCurrencyType"],
        quoteCurrencyDecimals: json["quoteCurrencyDecimals"],
        quoteCurrencyIconUrl: json["quoteCurrencyIconUrl"],
        quoteCurrencyTotalsPrecision: json["quoteCurrencyTotalsPrecision"],
        quoteCurrencyRoundingPrecision: json["quoteCurrencyRoundingPrecision"],
        quoteCurrencyEurPrice: json["quoteCurrencyEurPrice"],
        pairSlug: json["pairSlug"],
        status: json["status"],
        price: json["price"]?.toDouble(),
        change24H: json["change24h"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        isFav: json["isFav"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "baseCurrencySlug": baseCurrencySlug,
        "baseCurrencyShortName": baseCurrencyShortName,
        "baseCurrencyType": baseCurrencyType,
        "baseCurrencyDecimals": baseCurrencyDecimals,
        "baseCurrencyIconUrl": baseCurrencyIconUrl,
        "baseCurrencyTotalsPrecision": baseCurrencyTotalsPrecision,
        "baseCurrencyRoundingPrecision": baseCurrencyRoundingPrecision,
        "baseCurrencyEurPrice": baseCurrencyEurPrice,
        "quoteCurrencySlug": quoteCurrencySlug,
        "quoteCurrencyShortName": quoteCurrencyShortName,
        "quoteCurrencyType": quoteCurrencyType,
        "quoteCurrencyDecimals": quoteCurrencyDecimals,
        "quoteCurrencyIconUrl": quoteCurrencyIconUrl,
        "quoteCurrencyTotalsPrecision": quoteCurrencyTotalsPrecision,
        "quoteCurrencyRoundingPrecision": quoteCurrencyRoundingPrecision,
        "quoteCurrencyEurPrice": quoteCurrencyEurPrice,
        "pairSlug": pairSlug,
        "status": status,
        "price": price,
        "change24h": change24H,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "isFav": isFav,
      };
}
