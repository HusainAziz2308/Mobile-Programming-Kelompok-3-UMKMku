import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/services/auth_service.dart';

/// Menolak akses tanpa login, atau dengan peran yang salah.
class AuthMiddleware extends GetMiddleware {
  final String? role;
  AuthMiddleware({this.role});

  @override
  RouteSettings? redirect(String? route) {
    final auth = Get.find<AuthService>();
    if (!auth.isLoggedIn) return const RouteSettings(name: Routes.login);
    if (role != null && auth.role != role) {
      return RouteSettings(name: auth.homeRoute);
    }
    return null;
  }
}
