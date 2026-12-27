import 'package:flutter/material.dart';

class SignUpController extends ChangeNotifier {
  /// Text Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  /// Focus Nodes
  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();
  // Loading State
  bool isLoading = false;

  // Obscure Text State
  bool obscureText_password = true;
  bool obscureText_confirmPassword = true;

  bool _isDisposed = false;

  void Focus_Scope(BuildContext context) {
    FocusScope.of(context).unfocus();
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

  void obscureTextToggle_password() {
    obscureText_password = !obscureText_password;
    notifyListeners();
  }

  void obscureTextToggle_confirmPassword() {
    obscureText_confirmPassword = !obscureText_confirmPassword;
    notifyListeners();
  }

  // Reset Login Form
  void resetForm() {
    if (_isDisposed) return;

    // Clear Text Fields
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();

    // Remove Focus
    emailFocusNode.unfocus();
    passwordFocusNode.unfocus();
    confirmPasswordFocusNode.unfocus();

    // Reset Password Visibility
    obscureText_confirmPassword = true;
    obscureText_password = true;

    notifyListeners();
  }

  void disposeControllers() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
  }

  @override
  void dispose() {
    _isDisposed = true;
    disposeControllers();
    super.dispose();
  }

  Future<bool> signIn() async {
    // Get User Data
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    try {
      isLoading = true;
      notifyListeners();

      // Authentication logic here

      await Future.delayed(const Duration(seconds: 2));
      if (_isDisposed) return false;

      resetForm();

      return true;
    } catch (e) {
      debugPrint('Sign In Error: $e');
      return false;
    } finally {
      isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }
}
