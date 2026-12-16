import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/products/presentation/views/product_details_view.dart';
import 'package:ordary/features/products/presentation/views/products_view.dart';
import 'package:ordary/features/supermarket/presentation/views/store_details_view.dart';
import 'package:ordary/features/supermarket/presentation/views/supermarket_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester, {
    required String route,
    String languageCode = 'ar',
    Size surfaceSize = const Size(390, 844),
  }) async {
    tester.view.physicalSize = surfaceSize;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({
      'has_selected_language': true,
      'selected_language_code': languageCode,
    });
    final preferences = await SharedPreferences.getInstance();
    final router = AppRouter.createRouter()..go(route);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'SupermarketView renders Arabic sections, filters, and navigates',
    (tester) async {
      await pumpRoute(tester, route: Routes.supermarket, languageCode: 'ar');

      expect(find.byType(SupermarketView), findsOneWidget);
      expect(find.text('مدينة نصر، القاهرة'), findsOneWidget);
      expect(find.text('صورة بانر العروض'), findsOneWidget);
      expect(find.text('PROMO BANNER IMAGE'), findsOneWidget);
      expect(find.text('تسوق حسب القسم'), findsOneWidget);
      expect(find.text('الماركت'), findsOneWidget);
      expect(find.text('التسالي'), findsOneWidget);
      expect(find.text('منتجات الألبان'), findsOneWidget);
      expect(find.text('العروض الخاصة'), findsOneWidget);
      expect(find.text('65 ج.م'), findsOneWidget);
      expect(find.text('120 ج.م'), findsOneWidget);
      expect(find.text('85 ج.م'), findsOneWidget);
      expect(find.text('الأكثر طلباً'), findsOneWidget);
      expect(find.byType(SafeArea), findsOneWidget);
      expect(find.text('160 ج.م'), findsOneWidget);
      expect(find.text('180 ج.م'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'الأكثر');
      await tester.pumpAndSettle();
      expect(find.text('160 ج.م'), findsOneWidget);
      expect(find.text('65 ج.م'), findsNothing);

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();
      expect(find.text('65 ج.م'), findsOneWidget);

      await tester.tap(find.text('الماركت'));
      await tester.pumpAndSettle();
      expect(find.byType(StoreDetailsView), findsOneWidget);

      Navigator.of(tester.element(find.byType(StoreDetailsView))).pop();
      await tester.pumpAndSettle();
      expect(find.byType(SupermarketView), findsOneWidget);

      await tester.tap(find.text('65 ج.م'));
      await tester.pumpAndSettle();
      expect(find.byType(StoreDetailsView), findsOneWidget);

      Navigator.of(tester.element(find.byType(StoreDetailsView))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.text('عرض الكل').first);
      await tester.pumpAndSettle();
      expect(find.byType(ProductsView), findsOneWidget);
    },
  );

  testWidgets('SupermarketView supports English locale & narrow viewport', (
    tester,
  ) async {
    await pumpRoute(
      tester,
      route: Routes.supermarket,
      languageCode: 'en',
      surfaceSize: const Size(320, 568),
    );

    expect(find.text('Shop by Category'), findsOneWidget);
    expect(find.text('Market'), findsOneWidget);
    expect(find.text('Snacks'), findsOneWidget);
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('Most Popular'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('StoreDetailsView updates favorites, search, and cart summary', (
    tester,
  ) async {
    await pumpRoute(tester, route: Routes.storeDetails, languageCode: 'ar');

    expect(find.byType(StoreDetailsView), findsOneWidget);
    expect(find.text('Metro'), findsAtLeastNWidgets(1));
    expect(find.text('metro store'), findsOneWidget);
    expect(find.text('0 E£'), findsOneWidget);
    expect(find.text('0.0 ★'), findsOneWidget);
    expect(find.text('30-60 min'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('30-60 min')).textDirection,
      TextDirection.ltr,
    );
    expect(find.text('هاربيك منظف المراحيض (زجاجة)'), findsOneWidget);
    expect(find.text('كلوركس ألوان 4 لتر (زجاجة)'), findsOneWidget);
    expect(find.text('العناصر: 1'), findsOneWidget);
    expect(find.text('الإجمالي: 96 E£'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();
    expect(find.text('العناصر: 2'), findsOneWidget);
    expect(find.text('الإجمالي: 234 E£'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('ابحث في منتجات المتجر'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'كلوركس');
    await tester.pumpAndSettle();
    expect(find.text('كلوركس ألوان 4 لتر (زجاجة)'), findsOneWidget);
    expect(find.text('هاربيك منظف المراحيض (زجاجة)'), findsNothing);

    await tester.tap(find.text('كلوركس ألوان 4 لتر (زجاجة)'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailsView), findsOneWidget);
  });

  testWidgets('StoreDetailsView renders cleanly in English wide layout', (
    tester,
  ) async {
    await pumpRoute(
      tester,
      route: Routes.storeDetails,
      languageCode: 'en',
      surfaceSize: const Size(430, 932),
    );

    expect(find.text('Detergents'), findsOneWidget);
    expect(find.text('Items: 1'), findsOneWidget);
    expect(find.text('Total: 96 EGP'), findsOneWidget);
    expect(find.text('View Cart'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
