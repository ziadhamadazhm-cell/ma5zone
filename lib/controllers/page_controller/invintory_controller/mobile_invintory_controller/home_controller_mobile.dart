import 'package:flutter/material.dart';
import 'package:m5zon_app/services/auth_services.dart';

class HomeControllerMobile extends ChangeNotifier {
  final AuthService _authService;

  /// Creates [HomeControllerMobile] with optional [authService] injection
  /// for easier testing while defaulting to the live [AuthService].
  HomeControllerMobile({AuthService? authService})
    : _authService = authService ?? AuthService();


  // Navigation
  int selectedIndex = 0;

  // User
  String? get currentUserName => _authService.currentUserName;

  // Logout
  Future<void> logout() async {
    await _authService.signOut();
  }

  // Change Navigation Page
  void changePage(int index) {
    if (selectedIndex == index) return;

    selectedIndex = index;
    notifyListeners();
  }
}
