import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/sales_chart_controller.dart';
import 'package:provider/provider.dart';

/// Interactive sales analytics card powered by `fl_chart` and [SalesChartController].
///
/// Architecture:
/// - **Model**: `WeeklySalesModel` (`lib/model/sales_chart_model.dart`)
/// - **Data**: `SalesChartData` (`lib/data/sales_chart_data.dart`)
/// - **Controller**: `SalesChartController` registered in `main.dart` `MultiProvider`
/// - **View (this file)**: Stateless UI listening via [Consumer<SalesChartController>]
class SalesChart extends StatelessWidget {
  const SalesChart({super.key});

  // Shared palette matching the dashboard design system.
  static const Color navy = Color(0xFF07131F);
  static const Color blue = Color(0xFF357ABD);
  static const Color lightBlue = Color(0xFF76B7F2);
  static const Color green = Color(0xFF20A568);

  @override
  Widget build(BuildContext context) {
    // Listens to SalesChartController and rebuilds whenever the selected week
    // or underlying sales data changes.
    return Consumer<SalesChartController>(
      builder: (context, controller, child) {
        final isPositive = controller.isPositiveGrowth;

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFFF0F2F5)),
            boxShadow: [
              BoxShadow(
                color: navy.withValues(alpha: 0.05),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Card Header (Analytics Icon + Title + Week Dropdown Selector)
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: blue.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.analytics_rounded,
                      color: blue,
                      size: 23,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sales Analytics',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: navy,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Track your business performance',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  // Dropdown to switch between weeks (This Week, Last Week, etc.).
                  _buildWeekSelector(controller),
                ],
              ),

              const SizedBox(height: 27),

              // 2. Revenue KPI Section
              const Text(
                'Total Revenue',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 7),

              // Formatted weekly revenue + currency + growth comparison badge.
              Row(
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        controller.formatNumber(controller.totalSales),
                        style: const TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                          color: navy,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 7),

                  const Text(
                    'EGP',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),

                  const Spacer(),

                  _buildGrowthIndicator(
                    isPositive: isPositive,
                    growthPercentage: controller.growthPercentage,
                  ),
                ],
              ),

              const SizedBox(height: 7),

              Text(
                controller.hasPreviousWeekComparison
                    ? 'Compared to previous week'
                    : 'No earlier comparison available',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // 3. Interactive 7-Day Line Chart (Saturday -> Friday)
              SizedBox(
                height: 205,
                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: math.max(1, controller.currentSales.length - 1)
                        .toDouble(),
                    minY: 0,
                    maxY: controller.chartMaxY,

                    // Horizontal dashed guide lines divided into 4 equal steps.
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      horizontalInterval: controller.chartMaxY / 4,
                      getDrawingHorizontalLine: (value) {
                        return const FlLine(
                          color: Color(0xFFEDF1F5),
                          strokeWidth: 1,
                          dashArray: [5, 5],
                        );
                      },
                    ),

                    borderData: FlBorderData(show: false),

                    // Only bottom weekday titles are enabled for a clean look.
                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 32,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final days = controller.weekDays;
                            final index = value.toInt();

                            if (index < 0 || index >= days.length) {
                              return const SizedBox.shrink();
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Text(
                                days[index],
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF929BA6),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // Shows the exact EGP revenue when the user touches a point.
                    lineTouchData: LineTouchData(
                      enabled: true,
                      handleBuiltInTouches: true,
                      touchTooltipData: LineTouchTooltipData(
                        getTooltipItems: (spots) {
                          return spots.map((spot) {
                            return LineTooltipItem(
                              '${controller.formatNumber(spot.y)} EGP',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            );
                          }).toList();
                        },
                      ),
                    ),

                    // Smooth curved line with white-centered dots and soft area fill.
                    lineBarsData: [
                      LineChartBarData(
                        spots: controller.chartSpots,
                        isCurved: true,
                        curveSmoothness: 0.35,
                        barWidth: 3,
                        gradient: const LinearGradient(
                          colors: [blue, lightBlue],
                        ),
                        isStrokeCapRound: true,
                        isStrokeJoinRound: true,

                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) {
                            return FlDotCirclePainter(
                              radius: 3,
                              color: Colors.white,
                              strokeWidth: 2,
                              strokeColor: blue,
                            );
                          },
                        ),

                        belowBarData: BarAreaData(
                          show: true,
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              blue.withValues(alpha: 0.20),
                              blue.withValues(alpha: 0.01),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                ),
              ),

              const SizedBox(height: 18),

              // 4. Bottom Summary Statistics (Invoices Count & Average Sale)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F9FC),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildStatistic(
                        icon: Icons.receipt_long_rounded,
                        title: 'Invoices',
                        value: '${controller.invoiceCount}',
                      ),
                    ),

                    Container(
                      height: 35,
                      width: 1,
                      color: const Color(0xFFE4E9EF),
                    ),

                    Expanded(
                      child: _buildStatistic(
                        icon: Icons.shopping_bag_rounded,
                        title: 'Avg. Sale',
                        value:
                            '${controller.formatNumber(controller.averageSale)} EGP',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds the week selection dropdown in the card's top-right corner.
  Widget _buildWeekSelector(SalesChartController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF1F5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: controller.selectedWeekIndex,
          isDense: true,
          borderRadius: BorderRadius.circular(14),
          dropdownColor: Colors.white,
          elevation: 5,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 18,
            color: navy,
          ),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: navy,
          ),
          items: controller.weeks.map((week) {
            return DropdownMenuItem<int>(
              value: week.weekIndex,
              child: Text(week.weekLabel),
            );
          }).toList(),
          onChanged: controller.selectWeek,
        ),
      ),
    );
  }

  /// Builds the green/red pill showing week-over-week growth percentage.
  Widget _buildGrowthIndicator({
    required bool isPositive,
    required double growthPercentage,
  }) {
    final color = isPositive ? green : const Color(0xFFDB3022);
    final background = isPositive
        ? const Color(0xFFEAF8F0)
        : const Color(0xFFFFEEEE);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPositive
                ? Icons.trending_up_rounded
                : Icons.trending_down_rounded,
            color: color,
            size: 15,
          ),
          const SizedBox(width: 4),
          Text(
            '${isPositive ? '+' : ''}${growthPercentage.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds one metric column inside the bottom summary container.
  Widget _buildStatistic({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 19, color: blue),
        const SizedBox(width: 8),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
              ),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
