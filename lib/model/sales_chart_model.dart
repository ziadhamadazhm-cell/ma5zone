/// Model representing one week of sales data for the [SalesChart] widget.
///
/// Mirrors the pattern of `DashboardCardModel` and `InventoryType`:
/// immutable data fields + computed helpers + map serialization ready for
/// Firestore / REST API integration later.
class WeeklySalesModel {
  /// Index of the week relative to now (0 = This Week, 1 = Last Week, ...).
  final int weekIndex;

  /// Human-readable label shown inside the week selector dropdown.
  final String weekLabel;

  /// Daily sales revenue ordered from Saturday (index 0) to Friday (index 6).
  final List<double> dailySales;

  /// Total number of invoices issued during this week.
  final int invoicesCount;

  const WeeklySalesModel({
    required this.weekIndex,
    required this.weekLabel,
    required this.dailySales,
    required this.invoicesCount,
  });

  /// Total revenue summed across all 7 days of the week.
  double get totalSales => dailySales.fold(0.0, (sum, value) => sum + value);

  /// Average invoice amount for this week (returns 0 if there are no invoices).
  double get averageSale => invoicesCount == 0 ? 0.0 : totalSales / invoicesCount;

  /// Creates a copy with updated values without mutating the original object.
  WeeklySalesModel copyWith({
    int? weekIndex,
    String? weekLabel,
    List<double>? dailySales,
    int? invoicesCount,
  }) {
    return WeeklySalesModel(
      weekIndex: weekIndex ?? this.weekIndex,
      weekLabel: weekLabel ?? this.weekLabel,
      dailySales: dailySales ?? this.dailySales,
      invoicesCount: invoicesCount ?? this.invoicesCount,
    );
  }

  /// Parses a [WeeklySalesModel] from a database document or JSON map.
  factory WeeklySalesModel.fromMap(Map<String, dynamic> map) {
    final rawSales = map['dailySales'] as List<dynamic>? ?? const [];
    return WeeklySalesModel(
      weekIndex: (map['weekIndex'] as num?)?.toInt() ?? 0,
      weekLabel: map['weekLabel'] as String? ?? 'This Week',
      dailySales: rawSales.map((e) => (e as num).toDouble()).toList(),
      invoicesCount: (map['invoicesCount'] as num?)?.toInt() ?? 0,
    );
  }

  /// Converts this model into a Map for saving to Firestore or JSON APIs.
  Map<String, dynamic> toMap() {
    return {
      'weekIndex': weekIndex,
      'weekLabel': weekLabel,
      'dailySales': dailySales,
      'invoicesCount': invoicesCount,
    };
  }
}
