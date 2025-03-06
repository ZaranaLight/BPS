import 'dart:convert';

TradeCoinModel tradeCoinModelFromJson(String str) =>
    TradeCoinModel.fromJson(json.decode(str));

String tradeCoinModelToJson(TradeCoinModel data) => json.encode(data.toJson());

class TradeCoinModel {
  int? total;
  int? totalPages;
  String? page;
  String? pageSize;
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
    String? page,
    String? pageSize,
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
            : List<TradeCoinData>.from(json["data"]!.map((x) => TradeCoinData.fromJson(x))),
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
  String? pairSlug;
  String? baseCurrencySlug;
  String? baseCurrencyShortName;
  String? baseCurrencyType;
  int? baseCurrencyDecimals;
  String? baseCurrencyIconUrl;
  int? baseCurrencyTotalsPrecision;
  int? baseCurrencyRoundingPrecision;
  String? baseCurrencyEurPrice;
  String? quoteCurrencySlug;
  String? quoteCurrencyShortName;
  String? quoteCurrencyType;
  int? quoteCurrencyDecimals;
  String? quoteCurrencyIconUrl;
  int? quoteCurrencyTotalsPrecision;
  int? quoteCurrencyRoundingPrecision;
  String? quoteCurrencyEurPrice;
  double? price;

  TradeCoinData({
    this.pairSlug,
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
    this.price,
  });

  TradeCoinData copyWith({
    String? pairSlug,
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
    double? price,
  }) =>
      TradeCoinData(
        pairSlug: pairSlug ?? this.pairSlug,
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
        price: price ?? this.price,
      );

  factory TradeCoinData.fromJson(Map<String, dynamic> json) => TradeCoinData(
        pairSlug: json["pairSlug"],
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
        price: json["price"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "pairSlug": pairSlug,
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
        "price": price,
      };
}
