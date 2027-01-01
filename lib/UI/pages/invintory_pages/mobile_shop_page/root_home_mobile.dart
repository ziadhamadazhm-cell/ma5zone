import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/categoryes.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/home_mobile.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/root_home_mobile.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_bottom_nav_bar.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/bottom_nav_controller.dart';
import 'package:provider/provider.dart';

class RootHome_mobile extends StatelessWidget {
  const RootHome_mobile({super.key});

  static List<Widget> pages = [
    HomeMobile(),
    SizedBox.shrink(), // Inventory
    Categoryes(), // Categories
    SizedBox.shrink(), // Profile
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BottomNavController(),
      child: Consumer<BottomNavController>(
        builder: (context, controller, child) {
          return Scaffold(
            backgroundColor: const Color(0xFFF8FAF9),

            body: IndexedStack(index: controller.currentIndex, children: pages),

            bottomNavigationBar: CustomBottomNavBar(
              currentIndex: controller.currentIndex,
              onTap: controller.changeIndex,
            ),
          );
        },
      ),
    );
  }
}
