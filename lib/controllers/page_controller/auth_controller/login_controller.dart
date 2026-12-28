import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoginController extends ChangeNotifier {
  // Text Controllers
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  // Loading State
  bool isLoading = false;

  // Obscure Text State
  bool obscureText = true;

  bool _isDisposed = false;

  // Login Function
  Future<bool> login() async {
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    try {
      isLoading = true;
      notifyListeners();

      // TODO: Add Firebase Authentication here

      await Future.delayed(const Duration(seconds: 2));
      if (_isDisposed) return false;

      resetForm();

      return true;
    } catch (e) {
      debugPrint('Login Error: $e');
      return false;
    } finally {
      isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  // Reset Login Form
  void resetForm() {
    if (_isDisposed) return;

    // Clear Text Fields
    emailController.clear();
    passwordController.clear();

    // Remove Focus
    emailFocusNode.unfocus();
    passwordFocusNode.unfocus();

    // Reset Password Visibility
    obscureText = true;

    notifyListeners();
  }

  

  // Toggle Password Visibility
  void obscureTextToggle() {
    obscureText = !obscureText;
    notifyListeners();
  }

  // Focus Out
  void focusOut(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  // Dispose
  @override
  void dispose() {
    _isDisposed = true;
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  // Validate Email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
    
  }

  // Validate Password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }

    return null;
  }

  


}
