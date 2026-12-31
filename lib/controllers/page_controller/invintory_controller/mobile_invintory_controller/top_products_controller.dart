import 'package:flutter/material.dart';
import 'package:m5zon_app/data/top_products_data.dart';
import 'package:m5zon_app/model/top_product_model.dart';

/// Sorting criteria supported by the Top Selling Products dashboard.
enum TopProductSortBy { revenue, unitsSold }

/// Controller (ChangeNotifier) responsible for managing the Top Selling
/// Products dashboard section in [HomeMobile].
///
/// Mirrors the exact architecture of [HomeController]:
/// - Stores private state (`_selectedPeriodIndex`, `_selectedCategory`, `_sortBy`).
/// - Exposes clean computed getters (`visibleProducts`, `totalRevenue`, `bestSeller`).
/// - Uses `notifyListeners()` to update only listening widgets.
class TopProductsController extends ChangeNotifier {
  /// Mutable copy of period-grouped products (seeded from [TopProductsData]).
  final Map<int, List<TopProductModel>> _productsByPeriod = {
    for (final entry in TopProductsData.productsByPeriod.entries)
      entry.key: List<TopProductModel>.from(entry.value),
  };

  /// Currently selected period index (default 1 = 'This Week').
  int _selectedPeriodIndex = 1;

  /// Currently selected category chip (default 'All').
  String _selectedCategory = 'All';

  /// Active sort criteria (by highest revenue or highest units sold).
  TopProductSortBy _sortBy = TopProductSortBy.revenue;

  /// Controls whether only top 4 products or the entire ranked list is shown.
  bool _showAll = false;

  /// Gets the list of available time-range labels (`Today`, `This Week`, ...).
  List<String> get periods => TopProductsData.periods;

  /// Gets the list of category filter labels (`All`, `Smartphones`, ...).
  List<String> get categories => TopProductsData.categories;

  /// Gets the currently selected time-range index.
  int get selectedPeriodIndex => _selectedPeriodIndex;

  /// Gets the currently active category chip.
  String get selectedCategory => _selectedCategory;

  /// Gets the current sorting mode.
  TopProductSortBy get sortBy => _sortBy;

  /// Returns true when the expanded list is visible.
  bool get showAll => _showAll;

  /// Checks if the given [category] chip is currently selected.
  bool isCategorySelected(String category) => _selectedCategory == category;

  /// Gets all products for the selected period, filtered by [_selectedCategory]
  /// and sorted according to [_sortBy].
  List<TopProductModel> get filteredProducts {
    final periodItems =
        _productsByPeriod[_selectedPeriodIndex] ?? const <TopProductModel>[];

    final filtered = _selectedCategory == 'All'
        ? List<TopProductModel>.from(periodItems)
        : periodItems.where((p) => p.category == _selectedCategory).toList();

    filtered.sort((a, b) {
      if (_sortBy == TopProductSortBy.unitsSold) {
        return b.unitsSold.compareTo(a.unitsSold);
      }
      return b.totalRevenue.compareTo(a.totalRevenue);
    });

    return filtered;
  }

  /// Gets the subset of products currently visible inside the dashboard card
  /// (top 4 by default, or all items when [_showAll] is true).
  List<TopProductModel> get visibleProducts {
    final list = filteredProducts;
    if (_showAll || list.length <= 4) return list;
    return list.take(4).toList();
  }

  /// Returns true when there are more than 4 products so the expand button shows.
  bool get canExpandList => filteredProducts.length > 4;

  /// Gets the #1 top-performing product in the current filtered view, or null.
  TopProductModel? get bestSeller =>
      filteredProducts.isEmpty ? null : filteredProducts.first;

  /// Gets the sum of all units sold across [filteredProducts].
  int get totalUnitsSold =>
      filteredProducts.fold(0, (sum, item) => sum + item.unitsSold);

  /// Gets the sum of revenue across [filteredProducts].
  double get totalRevenue =>
      filteredProducts.fold(0.0, (sum, item) => sum + item.totalRevenue);

  /// Gets the highest metric value among [filteredProducts] for progress-bar scaling.
  double get maxMetricValue {
    if (filteredProducts.isEmpty) return 1.0;
    if (_sortBy == TopProductSortBy.unitsSold) {
      final maxUnits = filteredProducts
          .map((e) => e.unitsSold)
          .reduce((a, b) => a > b ? a : b);
      return maxUnits <= 0 ? 1.0 : maxUnits.toDouble();
    }
    final maxRev = filteredProducts
        .map((e) => e.totalRevenue)
        .reduce((a, b) => a > b ? a : b);
    return maxRev <= 0 ? 1.0 : maxRev;
  }

  /// Calculates the normalized [0.0..1.0] progress ratio for a single product bar.
  double progressRatioFor(TopProductModel product) {
    final metric = _sortBy == TopProductSortBy.unitsSold
        ? product.unitsSold.toDouble()
        : product.totalRevenue;
    return (metric / maxMetricValue).clamp(0.0, 1.0);
  }

  /// Changes the selected time period (`Today`, `This Week`, `This Month`, `All Time`).
  void selectPeriod(int? index) {
    if (index == null || index == _selectedPeriodIndex) return;
    if (index < 0 || index >= periods.length) return;

    _selectedPeriodIndex = index;
    _showAll = false;
    notifyListeners();
  }

  /// Filters the ranked list by the tapped category chip.
  void selectCategory(String category) {
    if (_selectedCategory == category) return;

    _selectedCategory = category;
    _showAll = false;
    notifyListeners();
  }

  /// Toggles sorting between Revenue and Units Sold.
  void toggleSortMode() {
    _sortBy = _sortBy == TopProductSortBy.revenue
        ? TopProductSortBy.unitsSold
        : TopProductSortBy.revenue;
    notifyListeners();
  }

  /// Expands or collapses the product list beyond the top 4 items.
  void toggleShowAll() {
    _showAll = !_showAll;
    notifyListeners();
  }

  /// Replaces products for a period with live records fetched from Firestore/API.
  void setProductsForPeriod(int periodIndex, List<TopProductModel> products) {
    _productsByPeriod[periodIndex] = List<TopProductModel>.from(products);
    notifyListeners();
  }

  /// Formats numeric currency values with thousand separators (e.g. `624,000`).
  String formatNumber(double value) {
    final number = value.toStringAsFixed(0);
    return number.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }
}
