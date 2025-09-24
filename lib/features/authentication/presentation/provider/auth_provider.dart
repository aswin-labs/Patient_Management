import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:patients_management/core/routes/route_constants.dart';
import 'package:patients_management/core/utils/auth_storage_services.dart';
import 'package:patients_management/features/authentication/data/services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  final AuthStorageService _storageService = AuthStorageService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Login

  Future<void> login({
    required BuildContext context,
    required String username,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await AuthServices().login(
        username: username,
        password: password,
      );

      if (response.statusCode == 200) {
        await _storageService.saveToken(response.data['token']);
        if (!context.mounted) return;
        context.pushNamed(RouteConstants.home);
      }
    } catch (e) {
      log("Login error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
