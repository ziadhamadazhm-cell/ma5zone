import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/data/sales_chart_data.dart';
import 'package:m5zon_app/model/sales_chart_model.dart';

/// Controller (ChangeNotifier) responsible for managing the state and
/// calculations of the [SalesChart] widget.
///
/// Mirrors the exact architecture of [HomeController]:
/// - Holds private state (`_weeks`, `_selectedWeekIndex`).
/// - Exposes clean getters for the UI.
/// - Notifies listeners via `notifyListeners()` whenever state changes.
class SalesChartController extends ChangeNotifier {
  /// Full list of weekly sales datasets (seeded from [SalesChartData.weeks]).
  List<WeeklySalesModel> _weeks = SalesChartData.weeks;

  /// Currently selected week index inside the dropdown (0 = This Week).
  int _selectedWeekIndex = 0;

  /// Gets all available weekly datasets for the dropdown menu.
  List<WeeklySalesModel> get weeks => _weeks;

  /// Gets the currently selected week index.
  int get selectedWeekIndex => _selectedWeekIndex;

  /// Gets the ordered weekday labels (`Sat` .. `Fri`) for the chart X-axis.
  List<String> get weekDays => SalesChartData.weekDays;

  /// Gets the active [WeeklySalesModel] matching [_selectedWeekIndex],
  /// or returns an empty fallback if the list is empty.
  WeeklySalesModel get currentWeek {
    if (_weeks.isEmpty) {
      return const WeeklySalesModel(
        weekIndex: 0,
        weekLabel: 'This Week',
        dailySales: [0, 0, 0, 0, 0, 0, 0],
        invoicesCount: 0,
      );
    }

    final safeIndex = _selectedWeekIndex.clamp(0, _weeks.length - 1);
    return _weeks[safeIndex];
  }

  /// Gets the 7 daily revenue values for the currently selected week.
  List<double> get currentSales => currentWeek.dailySales;

  /// Gets the total revenue for the currently selected week.
  double get totalSales => currentWeek.totalSales;

  /// Gets the total number of invoices for the currently selected week.
  int get invoiceCount => currentWeek.invoicesCount;

  /// Gets the average revenue per invoice for the currently selected week.
  double get averageSale => currentWeek.averageSale;

  /// Gets the total revenue of the immediately preceding week (for comparison).
  double get previousWeekTotal {
    final previousIndex = _selectedWeekIndex + 1;
    if (previousIndex < 0 || previousIndex >= _weeks.length) {
      return 0.0;
    }
    return _weeks[previousIndex].totalSales;
  }

  /// Checks whether an earlier week exists to compute a growth comparison.
  bool get hasPreviousWeekComparison =>
      _selectedWeekIndex + 1 < _weeks.length && previousWeekTotal > 0;

  /// Calculates percentage growth compared to the previous week.
  double get growthPercentage {
    if (previousWeekTotal == 0) return 0.0;
    return ((totalSales - previousWeekTotal) / previousWeekTotal) * 100;
  }

  /// Returns true if growth is zero or positive.
  bool get isPositiveGrowth => growthPercentage >= 0;

  /// Computes a clean rounded upper bound for the chart Y-axis.
  ///
  /// Protects against empty lists or zero-only values when connected to
  /// fresh database records.
  double get chartMaxY {
    if (currentSales.isEmpty) return 1000.0;
    final maxValue = currentSales.reduce((a, b) => a > b ? a : b);
    if (maxValue <= 0) return 1000.0;
    return ((maxValue / 1000).ceil() + 1) * 1000.0;
  }

  /// Converts the current week's daily revenue list into [FlSpot] coordinates
  /// consumed by `fl_chart`'s [LineChart].
  List<FlSpot> get chartSpots {
    return List.generate(
      currentSales.length,
      (index) => FlSpot(index.toDouble(), currentSales[index]),
    );
  }

  /// Updates the active week when the user picks a new option from the dropdown.
  void selectWeek(int? index) {
    if (index == null || index == _selectedWeekIndex) return;
    if (index < 0 || index >= _weeks.length) return;

    _selectedWeekIndex = index;
    notifyListeners();
  }

  /// Replaces the weekly dataset with live records fetched from a database.
  ///
  /// Call this later from your repository/service layer once Firestore is wired.
  void setWeeklySales(List<WeeklySalesModel> newWeeks) {
    _weeks = List<WeeklySalesModel>.unmodifiable(newWeeks);
    if (_selectedWeekIndex >= _weeks.length) {
      _selectedWeekIndex = 0;
    }
    notifyListeners();
  }

  /// Formats numeric currency values with thousand separators (e.g. `39,500`).
  String formatNumber(double value) {
    final number = value.toStringAsFixed(0);
    return number.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }
}
