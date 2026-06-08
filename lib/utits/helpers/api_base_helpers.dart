import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as dio;

import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/exception/app_exception.dart';
import 'package:flutter_application_1/feature/authentication/controller/login/login_controller.dart';
import 'package:flutter_application_1/utits/constants/app_url.dart';
import 'package:flutter_application_1/utits/helpers/app_config.dart';
import 'package:get/get.dart';

class ApiBaseHelper {
  ApiBaseHelper._internal();

  static final ApiBaseHelper _instance = ApiBaseHelper._internal();

  factory ApiBaseHelper() => _instance;

  late final dio.Dio _dio = dio.Dio(
    dio.BaseOptions(
      baseUrl: AppConfig.baseUrl,
      headers: AppConfig.headers,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    ),
  )
    ..interceptors.add(ApiInterceptor())
    ..httpClientAdapter = IOHttpClientAdapter(
      createHttpClient: () {
        return HttpClient()
          ..badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
      },
    );

  // GET

  Future<dynamic> get(
    String url, {
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: dio.Options(
          headers: headers,
        ),
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  // POST

  Future<dynamic> post(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: body,
        options: dio.Options(
          headers: headers,
        ),
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  // PATCH

  Future<dynamic> patch(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.patch(
        url,
        data: body,
        options: dio.Options(
          headers: headers,
        ),
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  // PUT

  Future<dynamic> put(
    String url, {
    Map<String, dynamic> body = const {},
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: body,
        options: dio.Options(
          headers: headers,
        ),
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE

  Future<dynamic> delete(
    String url, {
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        options: dio.Options(
          headers: headers,
        ),
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  // MULTIPART

  Future<dynamic> postMultipart(
    String url, {
    required String key,
    String file = '',
    List<String> files = const [],
    Map<String, dynamic>? body,
  }) async {
    try {
      dio.FormData formData = dio.FormData();

      if (body != null) {
        formData.fields.addAll(
          body.entries.map(
            (e) => MapEntry(
              e.key,
              e.value.toString(),
            ),
          ),
        );
      }

      if (file.isNotEmpty) {
        formData.files.add(
          MapEntry(
            key,
            await dio.MultipartFile.fromFile(file),
          ),
        );
      }

      for (int i = 0; i < files.length; i++) {
        formData.files.add(
          MapEntry(
            '$key[$i]',
            await dio.MultipartFile.fromFile(
              files[i],
            ),
          ),
        );
      }

      final response = await _dio.post(
        url,
        data: formData,
      );

      return response.data;
    } on dio.DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(
    dio.DioException e,
  ) {
    switch (e.response?.statusCode) {
      case 400:
        return BadRequestException(
          e.response?.data?.toString() ?? "",
        );

      case 401:
        return UnauthorisedException(
          e.response?.data?.toString() ?? "",
        );

      case 403:
        return UnauthorisedException(
          "Forbidden",
        );

      case 404:
      case 422:
        return FetchDataException(
          e.response?.data?.toString() ?? "",
        );

      default:
        return FetchDataException(
          e.message ?? "Server Error",
        );
    }
  }
}

class ApiInterceptor extends dio.QueuedInterceptor {
  @override
  void onRequest(
    dio.RequestOptions options,
    dio.RequestInterceptorHandler handler,
  ) async {
    // final prefs = SharedPreferencesDataProvider();

    // bool token = await prefs.isLoged();

    // debugPrint(
    //   "TOKEN => $token",
    // );

    // if (token) {
    //   options.headers["Authorization"] = "Bearer $token";
    // }

    options.headers["Content-Type"] = "application/json";

    debugPrint(
      "REQUEST => ${options.uri}",
    );

    debugPrint(
      "BODY => ${options.data}",
    );

    handler.next(options);
  }

  @override
  void onResponse(
    dio.Response response,
    dio.ResponseInterceptorHandler handler,
  ) {
    debugPrint(
      "RESPONSE => ${response.requestOptions.uri}",
    );

    debugPrint(
      "DATA => ${response.data}",
    );

    handler.next(response);
  }

  @override
  void onError(
    dio.DioException err,
    dio.ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      try {
        debugPrint(
          "401 detected",
        );

        // refresh token api call

        // save token

        final response = await dio.Dio().fetch(
          err.requestOptions,
        );

        return handler.resolve(
          response,
        );
      } catch (e) {
        debugPrint(
          e.toString(),
        );

        if (!Get.isRegistered<LoginController>()) {
          Get.put(
            LoginController(),
          );
        }

        // Get.find<LoginController>()
        // .logout();

        handler.next(err);
      }
    }

    handler.next(err);
  }
}
