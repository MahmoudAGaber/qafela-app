import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:mime/mime.dart';
import '../../app/app_prefs.dart';
import '../../app/di.dart';



class AppServiceClient {
  final Dio _dio;

  final AppPrefs _appPrefs;
  AppServiceClient(this._dio, this._appPrefs);



  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic> data = const {},
    int timeoutMilliseconds = 20000,
    Map<String, dynamic>? queryParameters,
  }) async {
    final requestBody = {
      ...data,
      "version": 1,
      "uid": _appPrefs.getUserId(),
      "token": getIt<AppPrefs>().getUserToken(),
    //  "lang": getIt<AppPrefs>().getLocale().languageCode,
    };

    try {
      final response = await _dio.post(
        path,
        data: requestBody,
        queryParameters: queryParameters,
      );
      if (kDebugMode) print("postAll $path ${response.statusCode} ${response.data}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> body;

        if (response.data is String) {
          body = jsonDecode(response.data);
        } else {
          body = response.data;
          print("${body}");
        }


        if (body["token"] != null) {
          getIt<AppPrefs>().setToken(body["token"]);
        }

        return body;
      } else {
        if (kDebugMode) print("statusCode=${response.statusCode}");
        return {
          "errors": ["statusCode ${response.statusCode}"],
          "code": 0,
        };
      }
    }catch(e){
      if (e is DioError) {
        print('Error: ${e.response?.data}');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> get(
    String path, {
    int timeoutMilliseconds = 20000,
    Map<String, dynamic>? queryParameters,
  }) async {
    final requestBody = {
      "version": 1,
      "uid": _appPrefs.getUserId(),
      "token": getIt<AppPrefs>().getUserToken(),
    };

    try {
      final response = await _dio.get(
        path,
        queryParameters: {...requestBody, ...?queryParameters},
      );
      if (kDebugMode) print("getAll $path ${response.statusCode} ${response.data}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> body;

        if (response.data is String) {
          body = jsonDecode(response.data);
        } else {
          body = response.data;
          print("${body}");
        }

        if (body["token"] != null) {
          getIt<AppPrefs>().setToken(body["token"]);
        }

        return body;
      } else {
        if (kDebugMode) print("statusCode=${response.statusCode}");
        return {
          "errors": ["statusCode ${response.statusCode}"],
          "code": 0,
        };
      }
    } catch (e) {
      if (e is DioError) {
        print('Error: ${e.response?.data}');
      }
      rethrow;
    }
  }


  Future<bool> uploadFile(String uploadUrl, File file) async {
    final dio = Dio();
    final fileBytes = await file.readAsBytes();
    final fileType = lookupMimeType(file.path); // Get MIME type (e.g., "image/jpeg")
    try {

      final response = await dio.put(
        uploadUrl,
        data: fileBytes, // Send raw bytes directly
        options: Options(
          headers: {
            "Content-Type": fileType ?? "application/octet-stream",
            "x-amz-acl": "public-read",
          },
        ),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        throw Exception(
            'Failed to upload file: Status code ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }

  /// Fetches the conversion rate for a given currency code from exchangerate-api.
  Future<double> fetchCurrencyRate(String code) async {
    const String apiKey = 'b07d21831856098ff4d11efc';
    const String url = 'https://v6.exchangerate-api.com/v6/$apiKey/latest/USD';
    try {
      final response = await Dio().get(url);
      if (response.statusCode == 200 && response.data != null) {
        final rates = response.data['conversion_rates'];
        if (rates != null && rates[code] != null) {
          return (rates[code] as num).toDouble();
        }
      }
      return 1.0;
    } catch (e) {
      if (kDebugMode) print('fetchCurrencyRate error: $e');
      return 1.0;
    }
  }
}
