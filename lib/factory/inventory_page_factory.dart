import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/book_store_page/book_store_home.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/clothing_store_page/clothing_store_home.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/maintenance/home_maintenance.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/root_home_mobile.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/other_page/other_home.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/pharmacy_page/pharmacy_home.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/super_market_page/home_super_market.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/video_game/home_video_game.dart';

import 'package:m5zon_app/model/invintory_type_model.dart';

class InventoryPageFactory {
  static Widget getPage(InventoryType inventory) {
    final pages = <String, Widget>{
      'mobile': const RootHome_mobile(),
      'pharmacy': const PharmacyHome(),
      'super_market': const HomeSuperMarket(),
      'stationery': const BookStoreHome(),
      'clothing': const ClothingStoreHome(),
      'Video game store': const HomeVideoGame(),
      'maintenance': const HomeMaintenance(),
      'other': const OtherHome(),
    };

    return pages[inventory.id] ??
        const Scaffold(body: Center(child: Text('Inventory page not found')));
  }
}
