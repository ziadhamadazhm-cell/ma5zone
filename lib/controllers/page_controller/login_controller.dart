import 'package:flutter/material.dart';

class LoginController extends ChangeNotifier {
  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text Controllers
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  // Loading State
  bool isLoading = false;

  // Obscure Text State
  bool obscureText = true;

  // Login Function
  Future<void> login() async {
    final form = formKey.currentState;

    if (form == null || !form.validate()) return;

    // Get User Data
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    try {
      isLoading = true;
      notifyListeners();

      // Authentication logic here

      await Future.delayed(const Duration(seconds: 2));
       clearControllers();
      notifyListeners();
    } catch (e) {
      debugPrint('Login Error: $e');
    } finally {
      isLoading = false;
     
     
    }
  }

  // Clear Fields
  void clearControllers() {
    emailController.clear();
    passwordController.clear();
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
