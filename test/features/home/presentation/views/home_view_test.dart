import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/cart/presentation/views/cart_items_view.dart';
import 'package:ordary/features/custom_order/presentation/views/custom_order_view.dart';
import 'package:ordary/features/favorites/presentation/views/favorites_view.dart';
import 'package:ordary/features/home/presentation/manager/home_nav_cubit.dart';
import 'package:ordary/features/home/presentation/views/home_view.dart';
import 'package:ordary/features/pharmacy/presentation/views/pharmacy_view.dart';
import 'package:ordary/features/restaurants/presentation/views/restaurants_view.dart';
import 'package:ordary/features/supermarket/presentation/views/store_details_view.dart';
import 'package:ordary/features/supermarket/presentation/views/supermarket_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpHome(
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
    final router = AppRouter.createRouter()..go(Routes.home);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  test('HomeNavCubit switches valid indices and ignores invalid ones', () {
    final cubit = HomeNavCubit();
    expect(cubit.state, HomeNavCubit.homeIndex);

    cubit.selectTab(HomeNavCubit.cartIndex);
    expect(cubit.state, HomeNavCubit.cartIndex);

    cubit.selectTab(HomeNavCubit.menuIndex);
    expect(cubit.state, HomeNavCubit.menuIndex);

    cubit.selectTab(-1);
    expect(cubit.state, HomeNavCubit.menuIndex);

    cubit.selectTab(5);
    expect(cubit.state, HomeNavCubit.menuIndex);

    cubit.close();
  });

  testWidgets('HomeView renders all Arabic sections and switches tabs', (
    tester,
  ) async {
    await pumpHome(tester, languageCode: 'ar');

    expect(find.byType(HomeView), findsOneWidget);
    expect(find.text('مدينة نصر، القاهرة'), findsOneWidget);
    expect(find.text('عروض KOTTY'), findsOneWidget);
    expect(find.text('اختار القسم'), findsOneWidget);
    expect(find.text('طلب مخصوص'), findsOneWidget);
    expect(find.text('المتاجر المميزة'), findsOneWidget);
    expect(find.text('مترو ماركت'), findsOneWidget);
    expect(find.text('كارفور'), findsOneWidget);
    expect(find.text('العروض الخاصة'), findsOneWidget);
    expect(find.text('نسكويك'), findsOneWidget);
    expect(find.text('مسحوق غسيل'), findsOneWidget);
    expect(find.text('مكرونة'), findsOneWidget);

    await tester.tap(find.text('المطاعم'));
    await tester.pumpAndSettle();
    expect(find.byType(RestaurantsView), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('العودة للأقسام'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);

    await tester.tap(find.text('الصيدلية'));
    await tester.pumpAndSettle();
    expect(find.byType(PharmacyView), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('العودة للأقسام'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);

    await tester.tap(find.text('سوبر ماركت').first);
    await tester.pumpAndSettle();
    expect(find.byType(SupermarketView), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('العودة للأقسام'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);

    await tester.ensureVisible(find.text('مترو ماركت'));
    await tester.tap(find.text('مترو ماركت'));
    await tester.pumpAndSettle();
    expect(find.byType(StoreDetailsView), findsOneWidget);

    Navigator.of(tester.element(find.byType(StoreDetailsView))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);

    await tester.tap(find.text('طلب مخصوص'));
    await tester.pumpAndSettle();
    expect(find.byType(CustomOrderView), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('السابق'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);

    await tester.tap(find.text('المفضلة'));
    await tester.pumpAndSettle();
    expect(find.byType(FavoritesView), findsOneWidget);
    expect(find.text('سجل دخولك أولاً'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('السلة'));
    await tester.pumpAndSettle();
    expect(find.byType(CartItemsView), findsOneWidget);

    await tester.tap(find.text('طلباتي'));
    await tester.pumpAndSettle();
    expect(find.text('طلباتي'), findsWidgets);

    await tester.tap(find.text('القائمة'));
    await tester.pumpAndSettle();
    expect(find.text('القائمة'), findsWidgets);

    await tester.tap(find.text('الرئيسية'));
    await tester.pumpAndSettle();
    expect(find.text('عروض KOTTY'), findsOneWidget);
  });

  testWidgets('HomeView renders cleanly in English on small & large screens', (
    tester,
  ) async {
    for (final size in const [Size(320, 568), Size(430, 932)]) {
      await pumpHome(tester, languageCode: 'en', surfaceSize: size);

      expect(find.text('KOTTY Offers'), findsOneWidget);
      expect(find.text('Choose Category'), findsOneWidget);
      expect(find.text('Custom Order'), findsOneWidget);
      expect(find.text('Featured Stores'), findsOneWidget);
      expect(find.text('Special Offers'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
