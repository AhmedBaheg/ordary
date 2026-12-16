import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/cart/presentation/manager/cart_quantity_cubit.dart';
import 'package:ordary/features/cart/presentation/views/cart_items_view.dart';
import 'package:ordary/features/cart/presentation/views/checkout_summary_view.dart';
import 'package:ordary/features/cart/presentation/views/payment_view.dart';
import 'package:ordary/features/cart/presentation/widgets/cart_empty_state.dart';
import 'package:ordary/features/cart/presentation/widgets/cart_product_quick_dialog.dart';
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

  test('CartQuantityCubit updates item and checkout quantities accurately', () {
    final cubit = CartQuantityCubit();
    expect(cubit.state.itemsSubtotal, 725);
    expect(cubit.state.itemsTotal, 745);
    expect(cubit.state.checkoutTotal, 50);

    cubit.incrementItem(1);
    expect(cubit.state.shoesQty, 2);
    expect(cubit.state.itemsSubtotal, 1225);
    expect(cubit.state.itemsTotal, 1245);

    cubit.decrementItem(1);
    cubit.decrementItem(0);
    expect(cubit.state.croissantQty, 0);
    expect(cubit.state.itemsSubtotal, 500);

    cubit.incrementCheckout();
    expect(cubit.state.checkoutQty, 2);
    expect(cubit.state.checkoutSubtotal, 100);
    expect(cubit.state.checkoutTotal, 100);

    cubit.clearCheckout();
    expect(cubit.state.checkoutQty, 0);
    expect(cubit.state.checkoutTotal, 0);
    cubit.close();
  });

  testWidgets(
    'Cart flow navigates CartItems -> QuickDialog -> Checkout -> Payment',
    (tester) async {
      await pumpRoute(tester, route: Routes.cart, languageCode: 'ar');

      expect(find.byType(CartItemsView), findsOneWidget);
      expect(find.text('كروسان بالشوكولاتة'), findsOneWidget);
      expect(find.text('حذاء أديداس'), findsOneWidget);
      expect(find.text('725 ج.م'), findsOneWidget);
      expect(find.text('745 ج.م'), findsOneWidget);

      await tester.tap(find.text('حذاء أديداس'));
      await tester.pumpAndSettle();
      expect(find.byType(CartProductQuickDialog), findsOneWidget);
      expect(find.text('المنتج الإجمالي'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(find.text('1000 ج.م'), findsOneWidget);

      await tester.tap(find.text('تأكيد'));
      await tester.pumpAndSettle();
      expect(find.byType(CartProductQuickDialog), findsNothing);
      expect(find.text('1225 ج.م'), findsOneWidget);
      expect(find.text('1245 ج.م'), findsOneWidget);

      await tester.tap(find.text('تأكيد الطلبات'));
      await tester.pumpAndSettle();
      expect(find.byType(CheckoutSummaryView), findsOneWidget);
      expect(find.text('متجر كوتي'), findsOneWidget);
      expect(find.text('ساندوتش بطاطس سبايسي'), findsOneWidget);
      expect(find.text('− 5 ج.م'), findsOneWidget);
      expect(find.text('+ 5 ج.م'), findsOneWidget);

      await tester.tap(find.text('استمر للدفع'));
      await tester.pumpAndSettle();
      expect(find.byType(PaymentView), findsOneWidget);
      expect(find.text('94 ج.م'), findsOneWidget);

      await tester.tap(find.text('استلام من المطعم'));
      await tester.pumpAndSettle();
      expect(find.text('74 ج.م'), findsOneWidget);

      await tester.tap(find.text('أكد الطلب الان'));
      await tester.pumpAndSettle();
      expect(find.text('تم تأكيد طلبك بنجاح'), findsOneWidget);
    },
  );

  testWidgets(
    'Cart and Checkout screens render cleanly in English & small/large sizes',
    (tester) async {
      for (final route in [
        Routes.cart,
        Routes.checkoutSummary,
        Routes.payment,
      ]) {
        for (final size in const [Size(320, 568), Size(430, 932)]) {
          await pumpRoute(
            tester,
            route: route,
            languageCode: 'en',
            surfaceSize: size,
          );
          expect(tester.takeException(), isNull);
        }
      }
    },
  );

  testWidgets('CartItemsView displays CartEmptyState when cart has 0 items', (
    tester,
  ) async {
    await pumpRoute(tester, route: Routes.cart, languageCode: 'ar');

    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pumpAndSettle();

    expect(find.byType(CartEmptyState), findsOneWidget);
    expect(find.text('سلة التسوق فارغة'), findsOneWidget);
    expect(find.text('ابدأ التسوق'), findsOneWidget);
    expect(find.text('ستظهر المنتجات التي تضيفها هنا'), findsOneWidget);
  });
}
