import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/pharmacy/presentation/views/pharmacy_details_view.dart';
import 'package:ordary/features/pharmacy/presentation/views/pharmacy_view.dart';
import 'package:ordary/features/pharmacy/presentation/widgets/pharmacy_item_card.dart';
import 'package:ordary/features/products/presentation/views/product_details_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester,
    String route, {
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

  testWidgets('PharmacyView renders offers, pharmacies, search & navigation', (
    tester,
  ) async {
    await pumpRoute(tester, Routes.pharmacy, languageCode: 'ar');

    expect(find.byType(PharmacyView), findsOneWidget);
    expect(find.text('موقعك'), findsOneWidget);
    expect(find.text('بانر إعلاني'), findsOneWidget);
    expect(find.text('خصم 15%'), findsOneWidget);
    expect(find.text('خصم 20%'), findsOneWidget);
    expect(find.text('صيدلية العزبي'), findsOneWidget);
    expect(find.text('صيدلية 19011'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '19011');
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(PharmacyItemCard),
        matching: find.text('صيدلية 19011'),
      ),
      findsOneWidget,
    );
    expect(find.text('صيدلية العزبي'), findsNothing);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('صيدلية العزبي'));
    await tester.pumpAndSettle();
    expect(find.byType(PharmacyDetailsView), findsOneWidget);
  });

  testWidgets(
    'PharmacyDetailsView renders info, filters, medicines & navigates',
    (tester) async {
      await pumpRoute(tester, Routes.pharmacyDetails, languageCode: 'ar');

      expect(find.byType(PharmacyDetailsView), findsOneWidget);
      expect(find.text('PHARMACY'), findsOneWidget);
      expect(find.text('تواصل معنا'), findsOneWidget);
      expect(find.text('صور الروشتة'), findsOneWidget);
      expect(find.text('جميع المنتجات'), findsOneWidget);
      expect(find.text('دواء'), findsNWidgets(2));
      expect(find.text('500 ج.م'), findsNWidgets(2));

      await tester.tap(find.text('مسكن'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('دواء').first);
      await tester.pumpAndSettle();
      expect(find.byType(ProductDetailsView), findsOneWidget);
    },
  );

  testWidgets(
    'Pharmacy screens render cleanly in English on small & large sizes',
    (tester) async {
      for (final route in const [Routes.pharmacy, Routes.pharmacyDetails]) {
        for (final size in const [Size(320, 568), Size(430, 932)]) {
          await pumpRoute(tester, route, languageCode: 'en', surfaceSize: size);
          expect(tester.takeException(), isNull);
        }
      }
    },
  );
}
