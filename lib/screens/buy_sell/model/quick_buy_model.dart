import 'dart:convert';

QuickBuyModel quickBuyModelFromJson(String str) => QuickBuyModel.fromJson(json.decode(str));

String quickBuyModelToJson(QuickBuyModel data) => json.encode(data.toJson());

class QuickBuyModel {
  final int? userId;
  final String? transactionId;
  final String? fromAccount;
  final String? toAccount;
  final String? fromCurrency;
  final String? toCurrency;
  final double? fromAmount;
  final double? toAmount;
  final double? rate;
  final double? minFromAmount;
  final double? maxFromAmount;
  final double? minToAmount;
  final double? maxToAmount;
  final List<RouteElement>? routeElements;
  final String? signature;
  final DateTime? validUntil;
  final String? feeAmount;
  final String? feeCurrency;
  final String? status;
  final String? note;
  final RateRequest? rateRequest;

  QuickBuyModel({
    this.userId,
    this.transactionId,
    this.fromAccount,
    this.toAccount,
    this.fromCurrency,
    this.toCurrency,
    this.fromAmount,
    this.toAmount,
    this.rate,
    this.minFromAmount,
    this.maxFromAmount,
    this.minToAmount,
    this.maxToAmount,
    this.routeElements,
    this.signature,
    this.validUntil,
    this.feeAmount,
    this.feeCurrency,
    this.status,
    this.note,
    this.rateRequest,
  });

  QuickBuyModel copyWith({
    int? userId,
    String? transactionId,
    String? fromAccount,
    String? toAccount,
    String? fromCurrency,
    String? toCurrency,
    double? fromAmount,
    double? toAmount,
    double? rate,
    double? minFromAmount,
    double? maxFromAmount,
    double? minToAmount,
    double? maxToAmount,
    List<RouteElement>? routeElements,
    String? signature,
    DateTime? validUntil,
    String? feeAmount,
    String? feeCurrency,
    String? status,
    String? note,
    RateRequest? rateRequest,
  }) =>
      QuickBuyModel(
        userId: userId ?? this.userId,
        transactionId: transactionId ?? this.transactionId,
        fromAccount: fromAccount ?? this.fromAccount,
        toAccount: toAccount ?? this.toAccount,
        fromCurrency: fromCurrency ?? this.fromCurrency,
        toCurrency: toCurrency ?? this.toCurrency,
        fromAmount: fromAmount ?? this.fromAmount,
        toAmount: toAmount ?? this.toAmount,
        rate: rate ?? this.rate,
        minFromAmount: minFromAmount ?? this.minFromAmount,
        maxFromAmount: maxFromAmount ?? this.maxFromAmount,
        minToAmount: minToAmount ?? this.minToAmount,
        maxToAmount: maxToAmount ?? this.maxToAmount,
        routeElements: routeElements ?? this.routeElements,
        signature: signature ?? this.signature,
        validUntil: validUntil ?? this.validUntil,
        feeAmount: feeAmount ?? this.feeAmount,
        feeCurrency: feeCurrency ?? this.feeCurrency,
        status: status ?? this.status,
        note: note ?? this.note,
        rateRequest: rateRequest ?? this.rateRequest,
      );

  factory QuickBuyModel.fromJson(Map<String, dynamic> json) => QuickBuyModel(
    userId: json["userId"],
    transactionId: json["transactionId"],
    fromAccount: json["fromAccount"],
    toAccount: json["toAccount"],
    fromCurrency: json["fromCurrency"],
    toCurrency: json["toCurrency"],
    fromAmount: json["fromAmount"]?.toDouble(),
    toAmount: json["toAmount"]?.toDouble(),
    rate: json["rate"]?.toDouble(),
    minFromAmount: json["minFromAmount"]?.toDouble(),
    maxFromAmount: json["maxFromAmount"]?.toDouble(),
    minToAmount: json["minToAmount"]?.toDouble(),
    maxToAmount: json["maxToAmount"]?.toDouble(),
    routeElements: json["routeElements"] == null ? [] : List<RouteElement>.from(json["routeElements"]!.map((x) => RouteElement.fromJson(x))),
    signature: json["signature"],
    validUntil: json["validUntil"] == null ? null : DateTime.parse(json["validUntil"]),
    feeAmount: json["feeAmount"],
    feeCurrency: json["feeCurrency"],
    status: json["status"],
    note: json["note"],
    rateRequest: json["rateRequest"] == null ? null : RateRequest.fromJson(json["rateRequest"]),
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "transactionId": transactionId,
    "fromAccount": fromAccount,
    "toAccount": toAccount,
    "fromCurrency": fromCurrency,
    "toCurrency": toCurrency,
    "fromAmount": fromAmount,
    "toAmount": toAmount,
    "rate": rate,
    "minFromAmount": minFromAmount,
    "maxFromAmount": maxFromAmount,
    "minToAmount": minToAmount,
    "maxToAmount": maxToAmount,
    "routeElements": routeElements == null ? [] : List<dynamic>.from(routeElements!.map((x) => x.toJson())),
    "signature": signature,
    "validUntil": validUntil?.toIso8601String(),
    "feeAmount": feeAmount,
    "feeCurrency": feeCurrency,
    "status": status,
    "note": note,
    "rateRequest": rateRequest?.toJson(),
  };
}

class RateRequest {
  final String? fromCurrency;
  final String? toCurrency;
  final int? amount;
  final String? account;
  final String? partner;

  RateRequest({
    this.fromCurrency,
    this.toCurrency,
    this.amount,
    this.account,
    this.partner,
  });

  RateRequest copyWith({
    String? fromCurrency,
    String? toCurrency,
    int? amount,
    String? account,
    String? partner,
  }) =>
      RateRequest(
        fromCurrency: fromCurrency ?? this.fromCurrency,
        toCurrency: toCurrency ?? this.toCurrency,
        amount: amount ?? this.amount,
        account: account ?? this.account,
        partner: partner ?? this.partner,
      );

  factory RateRequest.fromJson(Map<String, dynamic> json) => RateRequest(
    fromCurrency: json["fromCurrency"],
    toCurrency: json["toCurrency"],
    amount: json["amount"],
    account: json["account"],
    partner: json["partner"],
  );

  Map<String, dynamic> toJson() => {
    "fromCurrency": fromCurrency,
    "toCurrency": toCurrency,
    "amount": amount,
    "account": account,
    "partner": partner,
  };
}

class RouteElement {
  final String? fromCurrency;
  final String? toCurrency;
  final String? exchange;
  final double? rate;

  RouteElement({
    this.fromCurrency,
    this.toCurrency,
    this.exchange,
    this.rate,
  });

  RouteElement copyWith({
    String? fromCurrency,
    String? toCurrency,
    String? exchange,
    double? rate,
  }) =>
      RouteElement(
        fromCurrency: fromCurrency ?? this.fromCurrency,
        toCurrency: toCurrency ?? this.toCurrency,
        exchange: exchange ?? this.exchange,
        rate: rate ?? this.rate,
      );

  factory RouteElement.fromJson(Map<String, dynamic> json) => RouteElement(
    fromCurrency: json["fromCurrency"],
    toCurrency: json["toCurrency"],
    exchange: json["exchange"],
    rate: json["rate"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "fromCurrency": fromCurrency,
    "toCurrency": toCurrency,
    "exchange": exchange,
    "rate": rate,
  };
}
