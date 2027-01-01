import 'package:flutter/material.dart';
import 'package:m5zon_app/model/card_dashbord_model.dart';

class DashboardCardsDataOverview {
  static const List<DashboardCardModel> summaryCards = [
    DashboardCardModel(
      title: 'Amount Due',
      value: '2,000 EGP',
      subtitle: 'Debtors',
      icon: Icons.access_time_rounded,
      gradient: LinearGradient(colors: [Color(0xFFF5A623), Color(0xFFE88D08)]),
    ),

    DashboardCardModel(
      title: 'Total Sales',
      value: '2,000 EGP',
      subtitle: 'Invoices',
      icon: Icons.trending_up_rounded,
      gradient: LinearGradient(colors: [Color(0xFF4A90E2), Color(0xFF357ABD)]),
    ),

    DashboardCardModel(
      title: 'Maintenance Ready',
      value: '0',
      subtitle: 'Nothing',
      icon: Icons.build_rounded,
      gradient: LinearGradient(colors: [Color(0xFFB748BC), Color(0xFF8E35A5)]),
    ),

    DashboardCardModel(
      title: 'Low Stock Products',
      value: '0',
      subtitle: 'Restock Required',
      icon: Icons.inventory_2_outlined,
      gradient: LinearGradient(colors: [Color(0xFFE92D54), Color(0xFFC91E45)]),
    ),
  ];

  static const List<DashboardCardModel> shortcutCards = [
    DashboardCardModel(
      title: 'Add Product',
      icon: Icons.add_box_rounded,
      gradient: LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF388E3C)]),
      isShortcut: true,
    ),
    DashboardCardModel(
      title: 'Add Category',
      icon: Icons.category_rounded,
      gradient: LinearGradient(colors: [Color(0xFF4A90E2), Color(0xFF4A90E2)]),
      isShortcut: true,
    ),

    DashboardCardModel(
      title: 'POS',
      icon: Icons.shopping_cart_rounded,
      gradient: LinearGradient(colors: [Color(0xFF057860), Color(0xFF057860)]),
      isShortcut: true,
    ),

    DashboardCardModel(
      title: 'New client',
      icon: Icons.person_add_rounded,
      gradient: LinearGradient(colors: [Color(0xFFE92D54), Color(0xFFE92D54)]),
      isShortcut: true,
    ),

    DashboardCardModel(
      title: 'Reports',
      icon: Icons.bar_chart_rounded,
      gradient: LinearGradient(colors: [Color(0xFFE88D08), Color(0xFFE88D08)]),
      isShortcut: true,
    ),
    DashboardCardModel(
      title: 'Shop expenses',
      icon: Icons.attach_money_rounded,
      gradient: LinearGradient(colors: [Color(0xFFB748BC), Color(0xFFB748BC)]),
      isShortcut: true,
    ),
  ];
}
