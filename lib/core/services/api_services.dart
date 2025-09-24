import 'package:dio/dio.dart';
import 'package:patients_management/core/utils/api_urls.dart';
import 'package:patients_management/core/utils/custom_interceptor.dart';

class ApiServices {
  static final Dio _dio = Dio(
      BaseOptions(
        baseUrl: ApiUrls.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        followRedirects: true,
        validateStatus: (_) => true,
        headers: {'Content-Type': 'application/json'},
      ),
    )
    ..interceptors.addAll([
      CustomInterceptor(),
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: false,
        error: false,
      ),
    ]);

  /// Generic GET request
  static Future<Response> get(String endpoint, {dynamic data}) async {
    try {
      return await _dio.get(endpoint, data: data);
    } on DioException catch (e) {
      throw Exception('GET request failed: $e');
    }
  }

  /// Generic POST request
  static Future<Response> post(
    String endpoint,
    dynamic data, {
    bool isFormData = false,
  }) async {
    try {
      final requestData = _formatData(data, isFormData);
      return await _dio.post(endpoint, data: requestData);
    } on DioException catch (e) {
      throw Exception('POST request failed: $e');
    }
  }

  /// Helper to convert to FormData if needed
  static dynamic _formatData(dynamic data, bool isFormData) {
    if (isFormData && data is Map<String, dynamic>) {
      return FormData.fromMap(data);
    }
    return data;
  }
}
