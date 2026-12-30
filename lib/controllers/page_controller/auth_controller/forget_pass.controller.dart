import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/services_controller/handel_error_services/_auth_error.dart';
import 'package:m5zon_app/services/auth_services.dart';

class ForgetPassController extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final FocusNode emailFocusNode = FocusNode();
  bool isLoading = false;
  bool _isDisposed = false;
  final AuthService _authService = AuthService();
   

  String? errorMessage;
  String? errorCode;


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

 Future<bool> Reset_pass() async {
    if (_isDisposed || isLoading) return false;

    final email = emailController.text.trim();

    isLoading = true;
    errorCode = null;
    errorMessage = null;
    notifyListeners();

    try {
      await _authService.resetPassword(email: email);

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
