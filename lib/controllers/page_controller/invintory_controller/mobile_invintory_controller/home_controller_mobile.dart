import 'package:flutter/material.dart';
import 'package:m5zon_app/services/auth_services.dart';

class HomeControllerMobile extends ChangeNotifier {
  final _authService = AuthService();

  String? get currentUserName => _authService.currentUserName;

  Future<void> logout() async {
    await _authService.signOut();
  }
}
