import 'package:flutter/material.dart';

class CategoryController extends ChangeNotifier {
  final TextEditingController categoryNameController = TextEditingController();

  IconData? _selectedIcon;

  IconData? get selectedIcon => _selectedIcon;

  void selectIcon(IconData icon) {
    _selectedIcon = icon;
    notifyListeners();
  }

  String? validateCategoryName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Category name is required';
    }

    return null;
  }

  void clearForm() {
    categoryNameController.clear();
    _selectedIcon = null;
    notifyListeners();
  }

  @override
  void dispose() {
    categoryNameController.dispose();
    super.dispose();
  }
}
