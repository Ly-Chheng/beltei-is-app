import 'dart:convert';
import 'dart:io';
import 'package:beltei_is_app/configs/app_base_url.dart';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class BaseApiService extends GetConnect {
  final String baseurl = Env.apiBELTEIISBaseUrl;
  final String baseurlSMSParent = Env.API_URL_SYS_PARENT;
  final String baseurlSMSStudent = Env.API_URL_SYS_STUDENT;
  final String baseurlSMSPayment = Env.API_URL_SYS_PAYMENT;

  final accessToken = GlobalConfig.accessToken;
  final refreshToken = GlobalConfig.refreshToken;
  final smsRefreshToken = GlobalConfig.smsRefreshToken;

  /// =================================
  /// UPLOAD IMAGE
  /// =================================
  Future<dynamic> uploadMultipart({
    required String endpoint,
    File? file,
    String? testUrl,
    String fileFieldName = 'profile',
    BaseUrl? baseUrl = BaseUrl.school,
    Map<String, String>? fields,
    Map<String, String>? additionalHeaders,
  }) async {
    final url = Uri.parse(testUrl ?? '${baseUrl?.url}$endpoint');
    final request = http.MultipartRequest('POST', url);

    request.headers.addAll({
      'Accept': 'application/json',
      'User-Agent': accessToken != null ? 'Bearer $accessToken' : '',
      'Accept-Language': Get.locale?.languageCode ?? 'km',
      if (additionalHeaders != null) ...additionalHeaders,
    });

    if (baseUrl != BaseUrl.school) {
      request.headers['Authorization'] = 'Bearer $smsRefreshToken';
    }

    if (fields != null) {
      request.fields.addAll(fields);
    }

    if (file != null) {
      request.files.add(
        await http.MultipartFile.fromPath(fileFieldName, file.path),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    return _returnResponse(response);
  }

  /// =================================
  /// NORMAL REQUEST
  /// =================================
  Future<dynamic> requests({
    required String endpoint,
    required Method? method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool isRefreshToken = false,
    String? testUrl,
    String? language,
    BaseUrl? baseUrl = BaseUrl.school, // parent | student | payment | school
  }) async {
    var localLang = Get.locale?.languageCode;
    if (localLang == 'km' && (baseUrl == BaseUrl.school)) localLang = 'kh';

    final fullUrl = Uri.parse(testUrl ?? '${baseUrl?.url}$endpoint');
    final acceptLanguage = language != null && language.isNotEmpty ? language : localLang ?? 'kh';
    final newsAccessToken = accessToken != null ? 'Bearer $accessToken' : '';
    final newsRefreshToken = refreshToken != null ? 'Bearer $refreshToken' : '';
    final userAgent = isRefreshToken ? newsRefreshToken : newsAccessToken;

    final defaultHeaders = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'User-Agent': userAgent,
      'Accept-Language': acceptLanguage,
    };

    if (baseUrl != BaseUrl.school) {
      defaultHeaders['Authorization'] = 'Bearer $smsRefreshToken';
    }

    final effectiveHeaders = {
      ...defaultHeaders,
      if (headers != null) ...headers,
    };

    try {
      final response = await _makeRequest(
        endpoint: fullUrl,
        method: method,
        headers: effectiveHeaders,
        body: body,
        query: query,
      ).timeout(const Duration(seconds: 15));

      return _returnResponse(response);
    } catch (e) {
      if (kDebugMode) {}
      return Future.error(e);
    }
  }

  Future<http.Response> _makeRequest({
    required Uri endpoint,
    required Method? method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? query,
    required Map<String, String> headers,
  }) async {
    final uriWithQuery = query != null ? endpoint.replace(queryParameters: query) : endpoint;

    switch (method) {
      case Method.get:
        return await http.get(
          uriWithQuery,
          headers: headers,
        );

      case Method.post:
        return await http.post(
          uriWithQuery,
          headers: headers,
          body: body != null ? json.encode(body) : null,
        );

      case Method.delete:
        return await http.delete(uriWithQuery, headers: headers);

      case Method.update:
        if (body != null) {
          return await http.put(
            uriWithQuery,
            headers: headers,
            body: json.encode(body),
          );
        }
        throw ArgumentError('Body must be included for PUT requests.');

      default:
        throw ArgumentError('Invalid HTTP method.');
    }
  }

  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return json.decode(response.body);

      case 400:
        throw Exception('Bad Request: ${response.body}');

      case 401:
        throw Exception('Unauthorized: ${response.body}');

      case 403:
        throw Exception('Forbidden: ${response.body}');

      case 404:
        throw Exception('Not Found: ${response.body}');

      case 500:
        throw Exception('Internal Server Error: ${response.body}');

      default:
        throw Exception('Unexpected Error: ${response.body}');
    }
  }
}

class ErrorModel {
  final int? statusCode;
  final dynamic bodyString;
  const ErrorModel({this.statusCode, this.bodyString});
}

enum Method {
  get,
  post,
  delete,
  update,
}

enum BaseUrl {
  parent, // for SMS
  student, // for SMS
  payment, // for SMS
  school; // for BIS

  String get url {
    switch (this) {
      case BaseUrl.parent:
        return Env.API_URL_SYS_PARENT;
      case BaseUrl.student:
        return Env.API_URL_SYS_STUDENT;
      case BaseUrl.payment:
        return Env.API_URL_SYS_PAYMENT;
      case BaseUrl.school:
        return Env.apiBELTEIISBaseUrl;
    }
  }
}
