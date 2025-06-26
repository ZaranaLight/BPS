import 'dart:convert';

TradeHistoryModel tradeHistoryModelFromJson(String str) =>
    TradeHistoryModel.fromJson(json.decode(str));

String tradeHistoryModelToJson(TradeHistoryModel data) =>
    json.encode(data.toJson());

class TradeHistoryModel {
  final List<Withdraw>? withdraw;

  TradeHistoryModel({
    this.withdraw,
  });

  TradeHistoryModel copyWith({
    List<Withdraw>? withdraw,
  }) =>
      TradeHistoryModel(
        withdraw: withdraw ?? this.withdraw,
      );

  factory TradeHistoryModel.fromJson(Map<String, dynamic> json) =>
      TradeHistoryModel(
        withdraw: json["withdraw"] == null
            ? []
            : List<Withdraw>.from(
                json["withdraw"]!.map((x) => Withdraw.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "withdraw": withdraw == null
            ? []
            : List<dynamic>.from(withdraw!.map((x) => x.toJson())),
      };
}

class Withdraw {
  final String? id;
  final OperationType? operationType;
  final Status? status;
  final DateTime? timestamp;
  final GenericExchangeModel? genericExchangeModel;

  Withdraw({
    this.id,
    this.operationType,
    this.status,
    this.timestamp,
    this.genericExchangeModel,
  });

  Withdraw copyWith({
    String? id,
    OperationType? operationType,
    Status? status,
    DateTime? timestamp,
    GenericExchangeModel? genericExchangeModel,
  }) =>
      Withdraw(
        id: id ?? this.id,
        operationType: operationType ?? this.operationType,
        status: status ?? this.status,
        timestamp: timestamp ?? this.timestamp,
        genericExchangeModel: genericExchangeModel ?? this.genericExchangeModel,
      );

  factory Withdraw.fromJson(Map<String, dynamic> json) => Withdraw(
        id: json["id"],
        operationType: operationTypeValues.map[json["operationType"]]!,
        status: statusValues.map[json["status"]]!,
        timestamp: json["timestamp"] == null
            ? null
            : DateTime.parse(json["timestamp"]),
        genericExchangeModel: json["genericExchangeModel"] == null
            ? null
            : GenericExchangeModel.fromJson(json["genericExchangeModel"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "operationType": operationTypeValues.reverse[operationType],
        "status": statusValues.reverse[status],
        "timestamp": timestamp?.toIso8601String(),
        "genericExchangeModel": genericExchangeModel?.toJson(),
      };
}

class GenericExchangeModel {
  final double? fromAmount;
  final Currency? fromCurrency;
  final double? toAmount;
  final String? toCurrency;
  final double? rate;
  final double? feeAmount;
  final Currency? feeCurrency;

  GenericExchangeModel({
    this.fromAmount,
    this.fromCurrency,
    this.toAmount,
    this.toCurrency,
    this.rate,
    this.feeAmount,
    this.feeCurrency,
  });

  GenericExchangeModel copyWith({
    double? fromAmount,
    Currency? fromCurrency,
    double? toAmount,
    String? toCurrency,
    double? rate,
    double? feeAmount,
    Currency? feeCurrency,
  }) =>
      GenericExchangeModel(
        fromAmount: fromAmount ?? this.fromAmount,
        fromCurrency: fromCurrency ?? this.fromCurrency,
        toAmount: toAmount ?? this.toAmount,
        toCurrency: toCurrency ?? this.toCurrency,
        rate: rate ?? this.rate,
        feeAmount: feeAmount ?? this.feeAmount,
        feeCurrency: feeCurrency ?? this.feeCurrency,
      );

  factory GenericExchangeModel.fromJson(Map<String, dynamic> json) =>
      GenericExchangeModel(
        fromAmount: json["fromAmount"]?.toDouble(),
        fromCurrency: currencyValues.map[json["fromCurrency"]]!,
        toAmount: json["toAmount"]?.toDouble(),
        toCurrency: json["toCurrency"],
        rate: json["rate"]?.toDouble(),
        feeAmount: json["feeAmount"]?.toDouble(),
        feeCurrency: currencyValues.map[json["feeCurrency"]]!,
      );

  Map<String, dynamic> toJson() => {
        "fromAmount": fromAmount,
        "fromCurrency": currencyValues.reverse[fromCurrency],
        "toAmount": toAmount,
        "toCurrency": toCurrency,
        "rate": rate,
        "feeAmount": feeAmount,
        "feeCurrency": currencyValues.reverse[feeCurrency],
      };
}

enum Currency { ETH, USDC }

final currencyValues = EnumValues({"ETH": Currency.ETH, "USDC": Currency.USDC});

enum OperationType { GENERIC_EXCHANGE }

final operationTypeValues =
    EnumValues({"GENERIC_EXCHANGE": OperationType.GENERIC_EXCHANGE});

enum Status { SUCCESS }

final statusValues = EnumValues({"SUCCESS": Status.SUCCESS});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
