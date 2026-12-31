import 'package:m5zon_app/model/sales_chart_model.dart';

/// Static / initial demo data source for the [SalesChart] widget.
///
/// Follows the exact same pattern as `DashboardCardsDataOverview` and
/// `InventoryTypes` (`lib/data/`): separates raw sample data from both
/// the controller logic and the UI widgets.
///
/// Later, when connecting a real database (e.g. Firestore), your controller
/// can replace this seed list with live fetched records.
abstract final class SalesChartData {
  /// Ordered weekday labels displayed along the chart's horizontal X-axis.
  static const List<String> weekDays = [
    'Sat',
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
  ];

  /// Demo weekly sales dataset (6 weeks back from the current week).
  static const List<WeeklySalesModel> weeks = [
    WeeklySalesModel(
      weekIndex: 0,
      weekLabel: 'This Week',
      dailySales: [3000, 4500, 3500, 7000, 5500, 8500, 7500],
      invoicesCount: 124,
    ),
    WeeklySalesModel(
      weekIndex: 1,
      weekLabel: 'Last Week',
      dailySales: [2500, 4000, 3000, 5000, 4500, 6500, 6000],
      invoicesCount: 105,
    ),
    WeeklySalesModel(
      weekIndex: 2,
      weekLabel: '2 Weeks Ago',
      dailySales: [3500, 3000, 5000, 6000, 4000, 7000, 8000],
      invoicesCount: 118,
    ),
    WeeklySalesModel(
      weekIndex: 3,
      weekLabel: '3 Weeks Ago',
      dailySales: [2000, 3500, 4500, 4000, 6000, 5500, 7000],
      invoicesCount: 97,
    ),
    WeeklySalesModel(
      weekIndex: 4,
      weekLabel: '4 Weeks Ago',
      dailySales: [4000, 5000, 3500, 6500, 7000, 8000, 9000],
      invoicesCount: 136,
    ),
    WeeklySalesModel(
      weekIndex: 5,
      weekLabel: '5 Weeks Ago',
      dailySales: [1500, 2500, 3000, 4500, 4000, 5000, 6000],
      invoicesCount: 89,
    ),
  ];
}
