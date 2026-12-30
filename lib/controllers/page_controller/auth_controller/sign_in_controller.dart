import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/services_controller/handel_error_services/_auth_error.dart';
import 'package:m5zon_app/services/auth_services.dart';

class SignUpController extends ChangeNotifier {
  // Auth Service
  final AuthService _authService;

  SignUpController({AuthService? authService})
    : _authService = authService ?? AuthService();

  // Text Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Focus Nodes
  final FocusNode nameFocusNode = FocusNode();
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();

  // Loading & Error State
  bool isLoading = false;
  String? errorMessage;
  String? errorCode;

  // Password Visibility
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  bool _isDisposed = false;

  // Unfocus
  void unfocusAll(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  // Validate Name
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name';
    }

    return null;
  }

  // Validate Email
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email address';
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegex.hasMatch(value.trim())) {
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

  // Validate Confirm Password
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Toggle Password Visibility
  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword = !obscureConfirmPassword;
    notifyListeners();
  }

  // Reset Form
  void resetForm() {
    if (_isDisposed) return;

    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    nameFocusNode.unfocus();
    emailFocusNode.unfocus();
    passwordFocusNode.unfocus();
    confirmPasswordFocusNode.unfocus();

    obscurePassword = true;
    obscureConfirmPassword = true;
    errorMessage = null;

    notifyListeners();
  }

  // Sign Up
  Future<bool> signUp() async {
    if (_isDisposed || isLoading) return false;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    isLoading = true;
    errorCode = null;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.signUp(name: name, email: email, password: password);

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

      debugPrint('Sign Up Error: $e');

      return false;
    } finally {
      if (!_isDisposed) {
        isLoading = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();

    super.dispose();
  }
}
