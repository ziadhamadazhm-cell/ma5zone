import 'package:flutter/material.dart';
import 'package:m5zon_app/model/invintory_type_model.dart';

abstract final class InventoryTypes {
  static const List<InventoryType> all = [
    InventoryType(
      id: 'mobile',
      name: 'Mobile phone shop',
      description: 'Manage your mobile inventory.',
      icon: Icons.phone_iphone,
      color: Colors.blue,
    ),
    InventoryType(
      id: 'super_market',
      name: 'Super Market',
      description: 'Manage your supermarket inventory.',
      icon: Icons.store,
      color: Colors.green,
    ),
    InventoryType(
      id: 'pharmacy',
      name: 'Pharmacy',
      description: 'Manage your pharmacy inventory.',
      icon: Icons.local_pharmacy,
      color: Colors.orange,
    ),
    InventoryType(
      id: 'stationery',
      name: 'Bookstore & Stationery',
      description: 'Manage books and stationery.',
      icon: Icons.local_library,
      color: Colors.purple,
    ),
    InventoryType(
      id: 'clothing',
      name: 'Clothing Store',
      description: 'Manage your clothing inventory.',
      icon: Icons.shopping_bag,
      color: Colors.red,
    ),
    InventoryType(
      id: 'Video game store',
      name: 'Video Game Store',
      description: 'Manage your video game store inventory.',
      icon: Icons.videogame_asset,
      color: Colors.blue,
    ),
    InventoryType(
      id: 'maintenance',
      name: 'Maintenance',
      description: 'Manage your maintenance inventory.',
      icon: Icons.build,
      color: Colors.grey,
    ),

    InventoryType(
      id: 'other',
      name: 'Other',
      description: 'Manage other types of inventory.',
      icon: Icons.inventory_2,
      color: Colors.teal,
    ),
  ];
}
