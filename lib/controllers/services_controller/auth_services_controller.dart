import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_snakbar.dart';
import 'package:m5zon_app/controllers/services_controller/handel_error_services/_auth_error.dart';
import 'package:m5zon_app/services/auth_services.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService;

  AuthController({AuthService? authService})
    : _authService = authService ?? AuthService();

  bool isLoading = false;
  String? errorMessage;

  /// Returns the currently signed-in user, or null if there is no user signed in.
  User? get currentUser => _authService.currentUser;
  bool get isLoggedIn => _authService.isLoggedIn;

  bool get isEmailVerified => _authService.isEmailVerified;
/// Returns a stream of authentication state changes, allowing you to listen for changes in the user's sign-in state.
  Stream<User?> get authStateChanges => _authService.authStateChanges;

  /// handles the execution of an asynchronous action and manages loading state and error handling.
  Future<void> _execute(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      await action();
    } on FirebaseAuthException catch (e) {
      final error = AuthErrorHandler.handle(e.code);

      errorMessage = error.message;

      CustomSnackBar.show(
        context: context,
        title: 'Authentication Error',
        message: error.message,
        type: SnackType.error,
      );
    } catch (e) {
      errorMessage = 'Something went wrong. Please try again.';

      CustomSnackBar.show(
        context: context,
        title: 'Error',
        message: errorMessage!,
        type: SnackType.error,
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

 
  // ==========================================
  // REGISTER
  // ==========================================

  Future<void> signUp({
    required BuildContext context,
    required String name,
    required String email,
    required String password,
  }) async {
    await _execute(context, () async {
      await _authService.signUp(name: name, email: email, password: password);
    });
  }

  // ==========================================
  // LOGIN
  // ==========================================
  Future<void> signIn({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    await _execute(context, () async {
      await _authService.signIn(email: email, password: password);
    });
  }

  // ==========================================
  // LOGOUT
  // ==========================================
  Future<void> signOut(BuildContext context) async {
    await _execute(context, () async {
      await _authService.signOut();
    });
  }

  // ==========================================
  // FORGOT PASSWORD
  // ==========================================

  Future<void> resetPassword(BuildContext context, String email) async {
    await _execute(context, () async {
      await _authService.resetPassword(email: email);
    });
  }

  // ==========================================
  // SEND VERIFICATION
  // ==========================================
  Future<void> sendVerificationEmail(BuildContext context) async {
    await _execute(context, () async {
      await _authService.sendVerificationEmail();
    });
  }

  Future<void> reloadUser(BuildContext context) async {
    await _execute(context, () async {
      await _authService.reloadUser();
    });
  }

  Future<void> updatePassword(BuildContext context, String password) async {
    await _execute(context, () async {
      await _authService.updatePassword(password);
    });
  }

  // ==========================================
  // CLEAR ERROR
  // ==========================================

  void clearError() {
    errorMessage = null;
    notifyListeners();
  }
}
