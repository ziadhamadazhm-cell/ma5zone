import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m5zon_app/UI/pages/auth_pages/forget_password.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/pages/auth_pages/sign_up.dart';
import 'package:m5zon_app/UI/pages/home/home.dart';
import 'package:m5zon_app/main.dart';

void _assertNoUnexpectedException(WidgetTester tester) {
  dynamic exception;
  while ((exception = tester.takeException()) != null) {
    final message = exception.toString();
    // Pre-existing asset issue: Image.asset is given an SVG file.
    if (message.contains('logo.svg') || message.contains('Invalid image data')) {
      continue;
    }
    fail('Unexpected exception: $exception');
  }
}

void _setPhoneViewport(WidgetTester tester) {
  // Use enough logical width/height so Flutter's wide Ahem test font fits Rows/Columns.
  tester.view.physicalSize = const Size(1440, 2800);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets(
    'navigating from SignUp back to LoginPage via pushAndRemoveUntil does not duplicate GlobalKey',
    (WidgetTester tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(const MyApp());
      await tester.pump();
      _assertNoUnexpectedException(tester);

      expect(find.byType(LoginPage), findsOneWidget);

      // Navigate to SignUp
      final signUpLink = find.text('Sign Up');
      await tester.ensureVisible(signUpLink);
      await tester.tap(signUpLink);
      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);

      expect(find.byType(SignUp), findsOneWidget);

      // Fill SignUp form fields
      final fields = find.byType(TextFormField);
      expect(fields, findsNWidgets(3));
      await tester.enterText(fields.at(0), 'user@example.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.enterText(fields.at(2), 'secret123');

      // Tap Sign Up button
      final signUpButton = find.widgetWithText(ElevatedButton, 'Sign Up');
      await tester.ensureVisible(signUpButton);
      await tester.tap(signUpButton);
      await tester.pump();

      // Wait for simulated 2-second async sign-up and route transition
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      _assertNoUnexpectedException(tester);

      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);

      expect(find.byType(LoginPage), findsOneWidget);
      expect(find.byType(SignUp), findsNothing);
    },
  );

  testWidgets(
    'LoginPage can navigate to ForgetPassword and back, and log in to Home',
    (WidgetTester tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(const MyApp());
      await tester.pump();
      _assertNoUnexpectedException(tester);

      // Go to ForgetPassword
      await tester.tap(find.text('Forgot Password?'));
      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);
      expect(find.byType(ForgetPassword), findsOneWidget);

      // Pop back to LoginPage
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);
      expect(find.byType(LoginPage), findsOneWidget);

      // Log in to Home
      final loginFields = find.byType(TextFormField);
      await tester.enterText(loginFields.at(0), 'user@example.com');
      await tester.enterText(loginFields.at(1), 'secret123');

      final loginButton = find.widgetWithText(ElevatedButton, 'Login');
      await tester.ensureVisible(loginButton);
      await tester.tap(loginButton);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);

      expect(find.byType(Home), findsOneWidget);
    },
  );

  testWidgets(
    'popping SignUp or ForgetPassword while loading does not use disposed controller',
    (WidgetTester tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(const MyApp());
      await tester.pump();
      _assertNoUnexpectedException(tester);

      // Open SignUp, trigger async signIn, then pop before 2s completes.
      await tester.ensureVisible(find.text('Sign Up'));
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();
      _assertNoUnexpectedException(tester);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'user@example.com');
      await tester.enterText(fields.at(1), 'secret123');
      await tester.enterText(fields.at(2), 'secret123');

      final signUpButton = find.widgetWithText(ElevatedButton, 'Sign Up');
      await tester.ensureVisible(signUpButton);
      await tester.tap(signUpButton);
      await tester.pump();

      await tester.ensureVisible(find.text('Login'));
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      // Advance past the 2-second async delay after SignUpController was disposed.
      await tester.pump(const Duration(seconds: 3));
      _assertNoUnexpectedException(tester);
      expect(find.byType(LoginPage), findsOneWidget);
    },
  );
}
