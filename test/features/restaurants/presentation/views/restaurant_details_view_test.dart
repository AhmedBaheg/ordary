import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/products/presentation/views/product_details_view.dart';
import 'package:ordary/features/restaurants/presentation/views/restaurant_details_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRestaurantDetails(
    WidgetTester tester, {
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
    final router = AppRouter.createRouter()..go(Routes.restaurantDetails);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('RestaurantDetailsView renders Arabic info, filters & meals', (
    tester,
  ) async {
    await pumpRestaurantDetails(tester, languageCode: 'ar');

    expect(find.byType(RestaurantDetailsView), findsOneWidget);
    expect(find.text('ماكدونالدز'), findsOneWidget);
    expect(find.text('مطعم • وجبات سريعة'), findsOneWidget);
    expect(find.text('مدينة نصر'), findsOneWidget);
    expect(find.text('30 - 45 دقيقة'), findsOneWidget);
    expect(find.text('جميع المنتجات'), findsOneWidget);
    expect(find.text('بيج ماك'), findsOneWidget);
    expect(find.text('ماك تشيكن'), findsOneWidget);
    expect(find.text('هابي ميل'), findsOneWidget);

    await tester.tap(find.text('برجر'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('بيج ماك'));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailsView), findsOneWidget);
  });

  testWidgets(
    'RestaurantDetailsView renders cleanly in English on small & large sizes',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpRestaurantDetails(
          tester,
          languageCode: 'en',
          surfaceSize: size,
        );

        expect(find.text("McDonald's"), findsOneWidget);
        expect(find.text('All Products'), findsOneWidget);
        expect(find.text('Big Mac'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
