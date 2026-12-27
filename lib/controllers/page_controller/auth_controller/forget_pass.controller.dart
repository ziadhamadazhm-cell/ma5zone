import 'package:flutter/material.dart';

class ForgetPassController extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  bool isLoading = false;
  bool _isDisposed = false;

  String? Function(String?)? validateEmail = (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  };

  void Focus_Scope(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  void forget_pass() async {
    // Get User Data
    final String email = emailController.text.trim();

    try {
      isLoading = true;
      notifyListeners();

      // Authentication logic here

      await Future.delayed(const Duration(seconds: 2));
      if (_isDisposed) return;

      clearControllers();
      notifyListeners();
    } catch (e) {
      debugPrint('Sign In Error: $e');
    } finally {
      isLoading = false;
      if (!_isDisposed) {
        notifyListeners();
      }
    }
  }

  void clearControllers() {
    if (_isDisposed) return;
    emailController.clear();
  }

  @override
  void dispose() {
    _isDisposed = true;
    emailController.dispose();
    emailFocusNode.dispose();
    super.dispose();
  }

  void resetForm() {
    if (_isDisposed) return;

    // Clear Text Fields
    emailController.clear();

    // Remove Focus
    emailFocusNode.unfocus();

    notifyListeners();
  }
}
