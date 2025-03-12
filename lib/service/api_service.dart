import 'dart:convert';
import 'dart:io';

import 'package:bps_mobile/common/methods.dart';
import 'package:bps_mobile/common/model/file_data_model.dart';
import 'package:bps_mobile/common/widget/common_toast.dart';
import 'package:bps_mobile/service/pref_service.dart';
import 'package:bps_mobile/utils/pref_keys.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<http.Response?> getApi({
    required String url,
    Map<String, String>? header,
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      header = header ?? appHeader();

      queryParams ??= {};
      String updatedUrl = url;
      queryParams.removeWhere(
          (key, value) => value == null || value.toString().isEmpty);
      queryParams =
          queryParams.map((key, value) => MapEntry(key, value.toString()));
      if (queryParams.isNotEmpty) {
        updatedUrl = "$url?${Uri(queryParameters: queryParams).query}";
      }

      debugPrint("Url = $url");
      debugPrint("Header = $header");
      final response = await http.get(Uri.parse(updatedUrl), headers: header);
      bool isExpired = await isTokenExpire(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> postApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
    bool skipNavigation = false,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response =
          await http.post(Uri.parse(url), headers: header, body: body);
      bool isExpired =
          await isTokenExpire(response, skipNavigation: skipNavigation);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> putApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response =
          await http.put(Uri.parse(url), headers: header, body: body);
      bool isExpired = await isTokenExpire(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> deleteApi({
    required String url,
    Map<String, String>? header,
    dynamic body,
  }) async {
    try {
      header = header ?? appHeader();
      header.addAll({
        "Content-Type": "application/json",
      });
      debugPrint("Url = $url");
      debugPrint("Header = $header");
      debugPrint("Body = $body");

      if (body is Map) {
        body = jsonEncode(body);
      }
      final response = await http.delete(
        Uri.parse(url),
        headers: header,
        body: body,
      );
      bool isExpired = await isTokenExpire(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Future<http.Response?> uploadFileWithDataApi({
    required String url,
    Map<String, String>? header,
    Map<String, String?>? body,
    List<FileDataModel> fileData = const [],
  }) async {
    body ??= {};
    body.removeWhere((key, value) => value == null || value.toString().isEmpty);
    final formattedBody =
        body.map((key, value) => MapEntry(key, value.toString()));

    header ??= {};
    header.addAll(appHeader());
    debugPrint("Url = $url");
    debugPrint("Header = $header");
    debugPrint("Body = $body");
    debugPrint("fileData = $fileData");
    try {
      var request = http.MultipartRequest("PUT", Uri.parse(url));
      request.fields.addAll(formattedBody);
      request.headers.addAll(header);
      for (FileDataModel element in fileData) {
        if (element.filePath == null || element.keyName == null) {
          continue;
        }
        request.files.add(
          http.MultipartFile(
            element.keyName ?? '',
            File(element.filePath!).readAsBytes().asStream(),
            File(element.filePath!).lengthSync(),
            filename: getFileName(File(element.filePath!)),
          ),
        );
      }

      final http.StreamedResponse streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse)
          .timeout(const Duration(seconds: 120));
      bool isExpired = await isTokenExpire(response);
      if (!isExpired) {
        return response;
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static Map<String, String> appHeader() {
    if (PrefService.getString(PrefKeys.accessToken).isEmpty) {
      return {};
    } else {
      return {
        "Authorization":
            "Bearer ${PrefService.getString(PrefKeys.accessToken)}",
      };
    }
  }

  static Future<bool> isTokenExpire(http.Response response,
      {bool skipNavigation = false}) async {
    if (response.statusCode == 401 || response.statusCode == 400) {
      // await PrefService.set(PrefKeys.accessToken, "");
      // await PrefService.set(PrefKeys.userUID, "");
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          showCustomToast(data['message'], error: true);
        }
      } catch (e) {
        debugPrint(e.toString());
      }
      /*if(!skipNavigation){
        Get.offAll(() => const RegisterScreen());
      }*/
      return true;
    } else {
      return false;
    }
  }
}
