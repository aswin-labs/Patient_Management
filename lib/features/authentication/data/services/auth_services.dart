import 'package:dio/dio.dart';
import 'package:patients_management/core/services/api_services.dart';
import 'package:patients_management/core/utils/api_urls.dart';

class AuthServices {
  // Login
  Future<Response> login({
    required String username,
    required String password,
  }) async {
    final response = await ApiServices.post(ApiUrls.login, {
      "username": username,
      "password": password,
    }, isFormData: true);
    return response;
  }
}
