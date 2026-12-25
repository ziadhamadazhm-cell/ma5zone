import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/page_controller/login_controller.dart';
import 'package:provider/provider.dart';

import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';

// Import your controllers here
// import 'package:m5zon_app/controllers/auth_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LoginController(),)
      ],

      child: MaterialApp(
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

        home:  LoginPage(),
      ),
    );
  }
}
