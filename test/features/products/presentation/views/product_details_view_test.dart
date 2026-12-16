import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/products/presentation/views/product_details_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpProductDetails(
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
    final router = AppRouter.createRouter()..go(Routes.productDetails);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('ProductDetailsView updates options, quantity, and total price', (
    tester,
  ) async {
    await pumpProductDetails(tester, languageCode: 'ar');

    expect(find.byType(ProductDetailsView), findsOneWidget);
    expect(find.text('تفاصيل العنصر'), findsOneWidget);
    expect(find.text('ساندوتش برجر'), findsOneWidget);
    expect(find.text('200 ج.م'), findsNWidgets(2));
    expect(find.text('الأحجام'), findsOneWidget);
    expect(find.text('الإضافات'), findsOneWidget);

    await tester.tap(find.text('300 جم'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('كاتشب'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('+'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(find.text('400 ج.م'), findsOneWidget);

    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets(
    'ProductDetailsView renders cleanly in English on small & large sizes',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpProductDetails(tester, languageCode: 'en', surfaceSize: size);

        expect(find.text('Item Details'), findsOneWidget);
        expect(find.text('Burger Sandwich'), findsOneWidget);
        expect(find.text('Sizes'), findsOneWidget);
        expect(find.text('Add-ons'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
