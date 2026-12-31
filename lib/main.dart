import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/home_mobile.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/root_home_mobile.dart';
import 'package:m5zon_app/controllers/const_controller/clock_controller.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/home_controller_mobile.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/sales_chart_controller.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/top_products_controller.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/forget_pass.controller.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/login_controller.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/sign_in_controller.dart';
import 'package:m5zon_app/controllers/page_controller/home_controller/home_controller.dart';
import 'package:m5zon_app/root/auth_gate.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'package:m5zon_app/UI/pages/home/home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginController()),

        ChangeNotifierProvider(create: (_) => SignUpController()),

        ChangeNotifierProvider(create: (_) => ForgetPassController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(create: (_) => HomeControllerMobile()),
        // Mobile Store Dashboard controllers (Sales Analytics & Top Selling Products)
        ChangeNotifierProvider(create: (_) => SalesChartController()),
        ChangeNotifierProvider(create: (_) => TopProductsController()),
        ChangeNotifierProvider(create: (_) => ClockController()),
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

      home: AuthGate(),
    );
  }
}
