import 'package:flutter/material.dart';

class DashboardCardModel {
  final String title;
  final String? value;
  final String? subtitle;
  final IconData icon;
  final Gradient gradient;
  final bool isShortcut;

  const DashboardCardModel({
    required this.title,
    this.value,
    this.subtitle,
    required this.icon,
    required this.gradient,
    this.isShortcut = false,
  });
}
