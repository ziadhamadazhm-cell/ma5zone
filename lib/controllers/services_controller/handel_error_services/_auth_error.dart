class AuthError {
  final String code;
  final String message;

  const AuthError({required this.code, required this.message});
}

class AuthErrorHandler {
  static AuthError handle(String code) {
    switch (code) {
      case 'email-already-in-use':
        return AuthError(
          code: code,
          message: 'This email is already registered.',
        );

      case 'invalid-email':
        return AuthError(code: code, message: 'Please enter a valid email.');

      case 'weak-password':
        return AuthError(code: code, message: 'Password is too weak.');

      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return AuthError(code: code, message: 'Invalid email or password.');

      case 'user-disabled':
        return AuthError(
          code: code,
          message: 'This account has been disabled.',
        );

      case 'too-many-requests':
        return AuthError(
          code: code,
          message: 'Too many attempts. Try again later.',
        );

      case 'network-request-failed':
        return AuthError(
          code: code,
          message: 'Check your internet connection.',
        );

      case 'requires-recent-login':
        return AuthError(
          code: code,
          message: 'Please sign in again to continue.',
        );

      case 'operation-not-allowed':
        return AuthError(
          code: code,
          message: 'This authentication method is disabled.',
        );
      case 'user-not-found':
        return AuthError(
          code: code,
          message: 'No account found with this email address.',
        );

      case 'missing-email':
        return AuthError(
          code: code,
          message: 'Please enter your email address.',
        );

      case 'expired-action-code':
        return AuthError(
          code: code,
          message: 'This password reset link has expired.',
        );

      case 'invalid-action-code':
        return AuthError(
          code: code,
          message: 'This password reset link is invalid.',
        );

      case 'email-change-needs-verification':
        return AuthError(
          code: code,
          message: 'Please verify your email address first.',
        );

      default:
        return AuthError(
          code: code,
          message: 'Something went wrong. Please try again.',
        );
    }
  }
}
