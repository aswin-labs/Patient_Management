import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:patients_management/core/utils/auth_storage_services.dart';

class CustomInterceptor extends Interceptor {
  CustomInterceptor();

  @override
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      // Skip adding token for login/signup
      if (!options.path.contains("/Login")) {
        final String? token = await AuthStorageService().getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      }

      options.headers['Content-Type'] =
          options.data is FormData ? 'multipart/form-data' : 'application/json';

      debugPrint("Request: ${options.method} ${options.path}");
      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint("Response: ${response.statusCode} ${response.data}");
    super.onResponse(response, handler);
  }
}
