import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/products/presentation/views/products_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpProducts(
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
    final router = AppRouter.createRouter()..go(Routes.products);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('ProductsView renders Arabic items, filters, and search', (
    tester,
  ) async {
    await pumpProducts(tester, languageCode: 'ar');

    expect(find.byType(ProductsView), findsOneWidget);
    expect(find.text('المنتجات'), findsOneWidget);
    expect(find.text('الكل'), findsOneWidget);
    expect(find.text('الخبز'), findsOneWidget);
    expect(find.text('الدقيق'), findsOneWidget);
    expect(find.text('تايد أوتوماتيك لافندر 2.5 كجم'), findsOneWidget);
    expect(find.text('180 ج.م'), findsOneWidget);
    expect(find.text('مسحوق غسيل للملابس'), findsOneWidget);
    expect(find.text('160 ج.م'), findsOneWidget);
    expect(find.text('تايد للغسالات الأوتوماتيك'), findsOneWidget);
    expect(find.text('195 ج.م'), findsOneWidget);
    expect(find.text('منظف ملابس مركز'), findsOneWidget);
    expect(find.text('145 ج.م'), findsOneWidget);

    await tester.tap(find.text('الخبز'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'اقتصادية');
    await tester.pumpAndSettle();
    expect(find.text('منظف ملابس مركز'), findsOneWidget);
    expect(find.text('مسحوق غسيل للملابس'), findsNothing);

    await tester.enterText(find.byType(TextField), 'غير موجود');
    await tester.pumpAndSettle();
    expect(find.text('لا توجد منتجات مطابقة'), findsOneWidget);
  });

  testWidgets(
    'ProductsView renders cleanly in English on small & large screens',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpProducts(tester, languageCode: 'en', surfaceSize: size);

        expect(find.text('Products'), findsOneWidget);
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Bread'), findsOneWidget);
        expect(find.text('Flour'), findsOneWidget);
        expect(find.text('Tide Automatic Lavender 2.5 kg'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
