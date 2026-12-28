import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/forget_pass.controller.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/login_controller.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/sign_in_controller.dart';
import 'package:m5zon_app/controllers/page_controller/home_controller/home_controller.dart';
import 'package:provider/provider.dart';

import 'package:m5zon_app/UI/pages/home/home.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginController()),

        ChangeNotifierProvider(create: (_) => SignUpController()),

        ChangeNotifierProvider(create: (_) => ForgetPassController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ma5zone app',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,

        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.black,
          selectionHandleColor: Color(0xFFDB3022),
          selectionColor: Color(0x33DB3022),
        ),
      ),

      home: const LoginPage(),
    );
  }
}
