import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m5zon_app/UI/pages/invintory_pages/mobile_shop_page/home_mobile.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/sales_chart.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/top_selling_products.dart';
import 'package:m5zon_app/controllers/const_controller/clock_controller.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/home_controller_mobile.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/sales_chart_controller.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/top_products_controller.dart';
import 'package:m5zon_app/services/auth_services.dart';
import 'package:provider/provider.dart';

class _FakeAuthService implements AuthService {
  @override
  String? get currentUserName => 'Ziad';

  @override
  Future<void> signOut() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeClockController extends ChangeNotifier implements ClockController {
  @override
  String get currentTime => '08:25:00 PM';
}

Widget _buildMobileDashboardTestApp({
  SalesChartController? salesController,
  TopProductsController? topProductsController,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<HomeControllerMobile>(
        create: (_) => HomeControllerMobile(authService: _FakeAuthService()),
      ),
      ChangeNotifierProvider<SalesChartController>(
        create: (_) => salesController ?? SalesChartController(),
      ),
      ChangeNotifierProvider<TopProductsController>(
        create: (_) => topProductsController ?? TopProductsController(),
      ),
      ChangeNotifierProvider<ClockController>.value(
        value: _FakeClockController(),
      ),
    ],
    child: const MaterialApp(home: HomeMobile()),
  );
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('SalesChart switches weeks via SalesChartController', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 2600);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final controller = SalesChartController();

    await tester.pumpWidget(
      ChangeNotifierProvider<SalesChartController>.value(
        value: controller,
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: SalesChart())),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sales Analytics'), findsOneWidget);
    expect(find.text('39,500'), findsOneWidget);
    expect(find.text('124'), findsOneWidget);

    await tester.tap(find.text('This Week'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Last Week').last);
    await tester.pumpAndSettle();

    expect(controller.selectedWeekIndex, 1);
    expect(find.text('31,500'), findsOneWidget);
    expect(find.text('105'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'TopSellingProducts filters categories, sorts, and expands via controller',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 2600);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final controller = TopProductsController();

      await tester.pumpWidget(
        ChangeNotifierProvider<TopProductsController>.value(
          value: controller,
          child: const MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(child: TopSellingProducts()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Top Selling Products'), findsOneWidget);
      expect(find.text('iPhone 15 Pro 256GB'), findsOneWidget);

      // Expand to view all 6 products
      await tester.tap(find.text('View All (6)'));
      await tester.pumpAndSettle();
      expect(controller.showAll, isTrue);
      expect(find.text('MagSafe Silicone Case'), findsOneWidget);

      // Filter by Chargers category
      await tester.tap(find.text('Chargers'));
      await tester.pumpAndSettle();
      expect(controller.selectedCategory, 'Chargers');
      expect(find.text('Anker 20W Fast Charger'), findsOneWidget);
      expect(find.text('iPhone 15 Pro 256GB'), findsNothing);

      // Switch back to All and toggle sort mode
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Revenue'));
      await tester.pumpAndSettle();
      expect(controller.sortBy, TopProductSortBy.unitsSold);
      expect(find.text('Units'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'HomeMobile renders SalesChart and TopSellingProducts cleanly with no overflow',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 2600);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildMobileDashboardTestApp());
      await tester.pumpAndSettle();

      expect(find.byType(SalesChart), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byType(TopSellingProducts),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.byType(TopSellingProducts), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
