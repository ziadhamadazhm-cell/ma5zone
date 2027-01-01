import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/add_category.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/categoryes.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_aleart_dialog.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton_logout.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_clock.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/dashboard_widgets/dashboard_summary_card.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/sales_chart.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/top_selling_products.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/welcome_widget_card.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/home_controller_mobile.dart';
import 'package:m5zon_app/data/dashboard_cards_data.dart';
import 'package:provider/provider.dart';

/// Main dashboard screen for the Mobile Shop inventory section.
class HomeMobile extends StatelessWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the shared HomeControllerMobile instance provided in main.dart
    // instead of creating a new controller on every build.
    final homeController = context.read<HomeControllerMobile>();

    return Scaffold(
      // Top AppBar: Dark mode button, Live Clock, User Name, and Logout button.
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.nightlight_round),
              color: const Color(0xFF263238),
            ),
            const CustomClock(),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 130),
            child: CustomText(
              text: ' ${homeController.currentUserName ?? 'User'} ',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 24, 43, 58),
              decoration: TextDecoration.underline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Gap(12),
          CustomBottomLogout(
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) {
                  return CustomAlertDialog(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    message: 'Are you sure you want to log out?',
                    confirmText: 'Logout',
                    cancelText: 'Cancel',
                    onConfirm: () async {
                      Navigator.pop(dialogContext);

                      await homeController.logout();

                      if (!context.mounted) return;

                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                        (route) => false,
                      );
                    },
                  );
                },
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),

      // Scrollable Dashboard Body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),

              // 1. Welcome Banner
              const WelcomeWidget(),
              const Gap(20),

              // 2. Overview KPIs Grid (2x2)
              const Row(
                children: [
                  Icon(
                    Icons.dashboard_rounded,
                    color: Color.fromARGB(255, 24, 43, 58),
                    size: 20,
                  ),
                  Gap(8),
                  CustomText(
                    text: "Overview",
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 24, 43, 58),
                  ),
                ],
              ),
              const Gap(10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.12,
                children: DashboardCardsDataOverview.summaryCards.map((card) {
                  return DashboardSummaryCard(
                    title: card.title,
                    value: card.value,
                    subtitle: card.subtitle,
                    icon: card.icon,
                    backgroundIcon: card.icon,
                    gradient: card.gradient,
                  );
                }).toList(),
              ),

              const Gap(20),

              // 3. Quick Shortcuts Grid (2x2)
              const CustomText(
                text: "Quick shortcuts ✔️",
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 24, 43, 58),
              ),
              const Gap(10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.12,
                children: DashboardCardsDataOverview.shortcutCards.map((card) {
                  return DashboardSummaryCard(
                    isShortcut: card.isShortcut,
                    title: card.title,
                    onTap: () {
                      if (card.title == 'Add Product') {
                        /// Navigate to the Add Product page
                      } else if (card.title == 'POS') {
                        /// Navigate to the POS page
                      } else if (card.title == 'New client') {
                        /// Navigate to the New Client page
                      } else if (card.title == 'Reports') {
                        /// Navigate to the Reports page
                      } else if (card.title == 'Add Category') {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (context) => Categoryes(),
                          ),
                        );
                      } else if (card.title == 'Shop expenses') {
                        /// Navigate to the Shop Expenses page
                      }
                    },
                    icon: card.icon,
                    backgroundIcon: card.icon,
                    gradient: card.gradient,
                  );
                }).toList(),
              ),

              const Gap(20),

              // 4. Notifications Center Card
              const CustomText(
                text: "Notifications Center",
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 24, 43, 58),
              ),
              SizedBox(
                height: 80,
                width: double.infinity,
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 8,
                  shadowColor: const Color.fromARGB(255, 24, 43, 58),
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: CustomText(
                      text: "No notifications available.",
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Colors.grey.shade900,
                    ),
                  ),
                ),
              ),

              const Gap(20),

              // 5. Sales Analytics Chart (Connected to SalesChartController)
              const CustomText(
                text: "Sales Overview",
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 24, 43, 58),
              ),
              const Gap(10),
              const SalesChart(),

              const Gap(20),

              // 6. Top Selling Products Dashboard (Connected to TopProductsController)
              const CustomText(
                text: "Top Selling Products",
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 24, 43, 58),
              ),
              const Gap(10),
              const TopSellingProducts(),

              const Gap(24),
            ],
          ),
        ),
      ),
    );
  }
}
