//HELPER CLASS
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:syncapi/src/domain/network/api_exception.dart';

class DioHelper {
  late final Dio _dio;

  DioHelper({required String baseUrl, String? apiKey}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          "accept": "application/json",
          if (apiKey != null) "Authorization": "Bearer $apiKey",
        },
      ),
    );

    _dio.interceptors.add(_interceptors());
  }

  // =========================
  // HTTP METHODS
  // =========================

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParams}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams);
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  ApiException _handleError(DioException error) {
    final status = error.response?.statusCode;

    final data = error.response?.data;

    String message = "Something went wrong";

    if (data is Map<String, dynamic>) {
      message =
          data['message'] ?? data['error'] ?? data['status_message'] ?? message;
    } else if (error.message != null) {
      message = error.message!;
    }

    debugPrint("❌ API ERROR => $message (code: $status)");

    return ApiException(message, statusCode: status);
  }

  // =========================
  // INTERCEPTORS
  // =========================

  InterceptorsWrapper _interceptors() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        debugPrint("➡️ [${options.method}] ${options.uri}");
        debugPrint("➡️ Headers: ${options.headers}");
        debugPrint("➡️ Body: ${options.data}");
        handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint("✅ Status: ${response.statusCode}");
        // debugPrint("✅ Data: ${response.data}");
        handler.next(response);
      },
      onError: (error, handler) {
        debugPrint("❌ Status: ${error.response?.statusCode}");
        debugPrint("❌ Data: ${error.response?.data}");
        handler.next(error);
      },
    );
  }
}
