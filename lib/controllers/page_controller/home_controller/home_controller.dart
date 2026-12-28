import 'package:flutter/material.dart';
import 'package:m5zon_app/model/invintory_type_model.dart';

class HomeController extends ChangeNotifier {
    
  InventoryType? _selectedInventory;
/// Gets the currently selected inventory type.
  InventoryType? get selectedInventory => _selectedInventory;
/// Checks if an inventory type is currently selected.
  bool get hasSelection => _selectedInventory != null;
/// Checks if the given inventory type is currently selected.
  bool isSelected(String id) {
    /// Returns true if the given inventory type is currently selected, false otherwise.
    return _selectedInventory?.id == id;
  }
/// Selects or deselects the given inventory type.
  void selectInventory(InventoryType inventory) {
    if (_selectedInventory?.id == inventory.id) {
      _selectedInventory = null;
    } else {
      _selectedInventory = inventory;
    }

    notifyListeners();
  }

  void clearSelection() {
    _selectedInventory = null;
    notifyListeners();
  }
}
