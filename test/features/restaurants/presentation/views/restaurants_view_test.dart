import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/restaurants/presentation/views/restaurant_details_view.dart';
import 'package:ordary/features/restaurants/presentation/views/restaurants_view.dart';
import 'package:ordary/features/restaurants/presentation/widgets/restaurants_list_item_card.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRestaurants(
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
    final router = AppRouter.createRouter()..go(Routes.restaurants);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('RestaurantsView renders Arabic sections, search & navigation', (
    tester,
  ) async {
    await pumpRestaurants(tester, languageCode: 'ar');

    expect(find.byType(RestaurantsView), findsOneWidget);
    expect(find.text('موقعك'), findsOneWidget);
    expect(find.text('مدينة نصر، القاهرة'), findsOneWidget);
    expect(find.text('بانر إعلاني'), findsOneWidget);
    expect(find.text('المطاعم المميزة'), findsOneWidget);
    expect(find.text('KOTTY Kitchen'), findsOneWidget);
    expect(find.text('مطعم البركة'), findsOneWidget);
    expect(find.text('العروض الخاصة'), findsOneWidget);
    expect(find.text('خصم 30% على الوجبات'), findsOneWidget);
    expect(find.text('ماكدونالدز'), findsOneWidget);
    expect(find.text('بازوكا'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'بازوكا');
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byType(RestaurantsListItemCard),
        matching: find.text('بازوكا'),
      ),
      findsOneWidget,
    );
    expect(find.text('ماكدونالدز'), findsNothing);

    await tester.enterText(find.byType(TextField), 'غير موجود');
    await tester.pumpAndSettle();
    expect(find.text('لا توجد مطاعم مطابقة'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('ماكدونالدز'));
    await tester.tap(find.text('ماكدونالدز'));
    await tester.pumpAndSettle();
    expect(find.byType(RestaurantDetailsView), findsOneWidget);
  });

  testWidgets(
    'RestaurantsView renders cleanly in English on small & large screens',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpRestaurants(tester, languageCode: 'en', surfaceSize: size);

        expect(find.text('Featured Restaurants'), findsOneWidget);
        expect(find.text('Special Offers'), findsOneWidget);
        expect(find.text('Restaurants'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Bazooka'),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text("McDonald's"), findsOneWidget);
        expect(find.text('Bazooka'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
