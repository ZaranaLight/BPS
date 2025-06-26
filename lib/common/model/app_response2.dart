import 'dart:convert';

import 'package:flutter/cupertino.dart';

AppResponse2<T> appResponse2FromJson<T>(
  String str, {
  T Function(List<Map<String, dynamic>>)? converter,
}) =>
    AppResponse2.fromJson(json.decode(str), converter: converter);

String appResponse2ToJson<T>(AppResponse2<T> data,
        {Map<String, dynamic> Function(T)? converter}) =>
    json.encode(data.toJson(converter: converter));

class AppResponse2<T> {
  String? status;
  String? message;
  T? data;

  bool get isSuccess => status == "SUCCESS";

  AppResponse2({
    this.status,
    this.message,
    this.data,
  });

  factory AppResponse2.fromJson(
    Map<String, dynamic> json, {
    T Function(List<Map<String, dynamic>>)? converter,
  }) {
    List<Map<String, dynamic>> dataList = [];

    try {
      dataList = List<Map<String, dynamic>>.from(json['data'] ?? []);
    } catch (e) {
      debugPrint(e.toString());
    }
    return AppResponse2(
      status: json["status"],
      message: json["message"],
      data: json["data"] is T
          ? json["data"]
          : converter != null
              ? converter(dataList)
              : null,
    );
  }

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
