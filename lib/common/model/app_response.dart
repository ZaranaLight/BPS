import 'dart:convert';

AppResponse<T> appResponseFromJson<T>(String str,
        {T Function(Map<String, dynamic>)? converter}) =>
    AppResponse.fromJson(json.decode(str), converter: converter);

String appResponseToJson<T>(AppResponse<T> data,
        {Map<String, dynamic> Function(T)? converter}) =>
    json.encode(data.toJson(converter: converter));

class AppResponse<T> {
  String? status;
  String? message;
  T? data;

  bool get isSuccess => status == "SUCCESS";

  AppResponse({
    this.status,
    this.message,
    this.data,
  });

  factory AppResponse.fromJson(Map<String, dynamic> json,
          {T Function(Map<String, dynamic>)? converter}) =>
      AppResponse(
        status: json["status"],
        message: json["message"],
        data: (json["data"] is T)
            ? json["data"]
            : (converter != null ? converter(json['data']) : null),
      );

  Map<String, dynamic> toJson({Map<String, dynamic> Function(T)? converter}) =>
      {
        "status": status,
        "message": message,
        "data": data is Map
            ? data
            : converter != null && data != null
                ? converter(data as T)
                : null,
      };
}
