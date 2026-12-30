import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/pages/home/home.dart';
import 'package:m5zon_app/services/auth_services.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator(color: Colors.red)),
          );
        }

        if (snapshot.data != null) {
          return const Home();
        }

        return const LoginPage();
      },
    );
  }
}
