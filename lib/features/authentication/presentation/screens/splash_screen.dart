import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:patients_management/core/routes/route_constants.dart';
import 'package:patients_management/core/utils/auth_storage_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthStorageService _authStorageService = AuthStorageService();

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    // Wait 3 seconds for splash
    await Future.delayed(const Duration(seconds: 3));

    // Get token
    final token = await _authStorageService.getToken();
    log(token.toString());

    if (!mounted) return;

    if (token != null && token.isNotEmpty) {
      // ✅ Token exists → Go to Home
      context.pushReplacementNamed(RouteConstants.home);
    } else {
      context.pushReplacementNamed(RouteConstants.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.asset('assets/splash_screen.png', fit: BoxFit.cover),
        ],
      ),
    );
  }
}
