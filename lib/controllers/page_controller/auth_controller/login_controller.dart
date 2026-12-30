import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/services_controller/handel_error_services/_auth_error.dart';
import 'package:m5zon_app/services/auth_services.dart';

class LoginController extends ChangeNotifier {
  final AuthService _authService;

  LoginController({AuthService? authService})
    : _authService = authService ?? AuthService();
  // Text Controllers
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  String? errorCode;

  // Loading State
  bool isLoading = false;

  String? errorMessage;

  // Obscure Text State
  bool obscureText = true;

  bool _isDisposed = false;

  // Login Function
  Future<bool> login() async {
    if (_isDisposed || isLoading) return false;

    final email = emailController.text.trim();
    final password = passwordController.text;

    isLoading = true;
    errorCode = null;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.signIn(email: email, password: password);

      resetForm();
      return true;
    } on FirebaseAuthException catch (e) {
      errorCode = e.code;

      final error = AuthErrorHandler.handle(e.code);
      errorMessage = error.message;

      debugPrint('Firebase Error: ${e.code}');
      debugPrint('Error Message: ${error.message}');

      return false;
    } catch (e) {
      errorCode = 'unknown';
      errorMessage = 'Something went wrong. Please try again.';

      debugPrint('Login Error: $e');

      return false;
    } finally {
      if (!_isDisposed) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  // Reset Login Form
  void resetForm() {
    if (_isDisposed) return;

    emailController.clear();
    passwordController.clear();

    emailFocusNode.unfocus();
    passwordFocusNode.unfocus();

    obscureText = true;
    errorMessage = null;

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
