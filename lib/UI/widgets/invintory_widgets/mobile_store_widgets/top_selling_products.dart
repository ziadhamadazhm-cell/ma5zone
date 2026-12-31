import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/top_products_controller.dart';
import 'package:m5zon_app/model/top_product_model.dart';
import 'package:provider/provider.dart';

/// Dashboard card displaying the ranked Top Selling Products for the Mobile Shop.
///
/// Built with the exact same architecture & design system as [SalesChart]:
/// - **Model**: `TopProductModel` (`lib/model/top_product_model.dart`)
/// - **Data**: `TopProductsData` (`lib/data/top_products_data.dart`)
/// - **Controller**: `TopProductsController` registered in `main.dart` `MultiProvider`
/// - **View (this file)**: Stateless UI listening via [Consumer<TopProductsController>]
class TopSellingProducts extends StatelessWidget {
  const TopSellingProducts({super.key});

  // Shared palette matching SalesChart and DashboardCardsDataOverview.
  static const Color navy = Color(0xFF07131F);
  static const Color blue = Color(0xFF357ABD);
  static const Color lightBlue = Color(0xFF76B7F2);
  static const Color green = Color(0xFF20A568);
  static const Color amber = Color(0xFFF5A623);
  static const Color red = Color(0xFFE92D54);

  @override
  Widget build(BuildContext context) {
    // Listens to TopProductsController and updates when period, category,
    // sort order, or expand state changes.
    return Consumer<TopProductsController>(
      builder: (context, controller, child) {
        final visibleItems = controller.visibleProducts;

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
              // 1. Card Header (Crown Icon + Title + Period Dropdown Selector)
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: amber.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.workspace_premium_rounded,
                      color: amber,
                      size: 23,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Top Selling Products',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: navy,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Best performing store items',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  _buildPeriodSelector(controller),
                ],
              ),

              const SizedBox(height: 18),

              // 2. Category Filter Chips + Sort Mode Toggle
              Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: controller.categories.map((category) {
                          final selected = controller.isCategorySelected(
                            category,
                          );
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GestureDetector(
                              onTap: () => controller.selectCategory(category),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? blue
                                      : const Color(0xFFF5F7FA),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: selected
                                        ? blue
                                        : const Color(0xFFEDF1F5),
                                  ),
                                ),
                                child: Text(
                                  category,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: selected ? Colors.white : navy,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _buildSortToggle(controller),
                ],
              ),

              const SizedBox(height: 20),

              // 3. Ranked Product List (or Empty State if filtered list is empty)
              if (visibleItems.isEmpty)
                _buildEmptyState()
              else
                Column(
                  children: List.generate(visibleItems.length, (index) {
                    final product = visibleItems[index];
                    final ratio = controller.progressRatioFor(product);
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index == visibleItems.length - 1 ? 0 : 16,
                      ),
                      child: _buildProductRow(
                        rank: index + 1,
                        product: product,
                        progressRatio: ratio,
                        controller: controller,
                      ),
                    );
                  }),
                ),

              // 4. Optional "Show All / Show Less" Button when > 4 products exist
              if (controller.canExpandList) ...[
                const SizedBox(height: 14),
                Center(
                  child: InkWell(
                    onTap: controller.toggleShowAll,
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            controller.showAll
                                ? 'Show Top 4'
                                : 'View All (${controller.filteredProducts.length})',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: blue,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            controller.showAll
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: blue,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 18),

              // 5. Bottom Summary Statistics (matches SalesChart's bottom bar)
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
                        icon: Icons.inventory_rounded,
                        title: 'Units Sold',
                        value: '${controller.totalUnitsSold} pcs',
                      ),
                    ),
                    Container(
                      height: 35,
                      width: 1,
                      color: const Color(0xFFE4E9EF),
                    ),
                    Expanded(
                      child: _buildStatistic(
                        icon: Icons.payments_rounded,
                        title: 'Top Revenue',
                        value:
                            '${controller.formatNumber(controller.totalRevenue)} EGP',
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

  /// Builds the time-period dropdown selector (`Today`, `This Week`, etc.).
  Widget _buildPeriodSelector(TopProductsController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF1F5)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: controller.selectedPeriodIndex,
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
          items: List.generate(
            controller.periods.length,
            (index) => DropdownMenuItem<int>(
              value: index,
              child: Text(controller.periods[index]),
            ),
          ),
          onChanged: controller.selectPeriod,
        ),
      ),
    );
  }

  /// Builds the button that switches ranking between Revenue and Units Sold.
  Widget _buildSortToggle(TopProductsController controller) {
    final isRevenue = controller.sortBy == TopProductSortBy.revenue;
    return InkWell(
      onTap: controller.toggleSortMode,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F7FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEDF1F5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.swap_vert_rounded, size: 15, color: blue),
            const SizedBox(width: 4),
            Text(
              isRevenue ? 'Revenue' : 'Units',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: navy,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds one ranked product row with rank badge, stock status, revenue,
  /// and an animated proportional progress bar.
  Widget _buildProductRow({
    required int rank,
    required TopProductModel product,
    required double progressRatio,
    required TopProductsController controller,
  }) {
    final rankColor = _rankColor(rank);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Rank Badge (#1, #2, #3...)
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: rankColor.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                '#$rank',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: rankColor,
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Category Icon Box
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(product.icon, size: 19, color: blue),
            ),

            const SizedBox(width: 10),

            // Product Title, Brand/Category & Stock Badge
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '${product.brand} • ${product.category}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      _buildStockBadge(product),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Right Column: Revenue & Units Sold
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${controller.formatNumber(product.totalRevenue)} EGP',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${product.unitsSold} sold',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: green,
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Proportional Performance Progress Bar
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progressRatio),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (context, animatedValue, child) {
              return LinearProgressIndicator(
                value: animatedValue,
                minHeight: 6,
                backgroundColor: const Color(0xFFF0F2F5),
                valueColor: AlwaysStoppedAnimation<Color>(rankColor),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Builds a subtle stock-health pill (`In Stock`, `Low`, or `Out`).
  Widget _buildStockBadge(TopProductModel product) {
    final Color badgeColor;
    final String label;

    if (product.isOutOfStock) {
      badgeColor = red;
      label = 'Out';
    } else if (product.isLowStock) {
      badgeColor = amber;
      label = 'Low (${product.remainingStock})';
    } else {
      badgeColor = green;
      label = '${product.remainingStock} left';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
          color: badgeColor,
        ),
      ),
    );
  }

  /// Builds the empty state when no products match the chosen filter.
  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 28),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 36,
              color: Color(0xFF929BA6),
            ),
            SizedBox(height: 8),
            Text(
              'No sales found for this category',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ],
        ),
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

  /// Maps rank position to a distinct visual accent color.
  Color _rankColor(int rank) {
    switch (rank) {
      case 1:
        return amber;
      case 2:
        return blue;
      case 3:
        return green;
      default:
        return const Color(0xFF64748B);
    }
  }
}
