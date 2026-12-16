import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/orders/data/data_sources/local/mock_orders_local_data_source.dart';
import 'package:ordary/features/orders/data/repo/orders_repo_impl.dart';
import 'package:ordary/features/orders/domain/entities/order_entity.dart';
import 'package:ordary/features/orders/domain/use_cases/get_orders_use_case.dart';
import 'package:ordary/features/orders/presentation/manager/orders_bloc.dart';
import 'package:ordary/features/orders/presentation/manager/orders_event.dart';
import 'package:ordary/features/orders/presentation/views/orders_view.dart';
import 'package:ordary/features/orders/presentation/widgets/order_details_sheet.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpOrdersFromHome(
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

    final navLabel = languageCode == 'ar' ? 'طلباتي' : 'Orders';
    await tester.tap(find.text(navLabel));
    await tester.pumpAndSettle();
  }

  test('OrdersBloc loads mock orders and filters by selected tab', () async {
    final bloc = OrdersBloc(
      getOrdersUseCase: const GetOrdersUseCase(
        OrdersRepoImpl(MockOrdersLocalDataSourceImpl()),
      ),
    );

    bloc.add(const LoadOrders());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.isLoaded, isTrue);
    expect(bloc.state.filteredOrders.single.status, OrderStatus.current);

    bloc.add(const SelectOrdersTab(OrderStatus.completed));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.filteredOrders.single.status, OrderStatus.completed);

    bloc.add(const SelectOrdersTab(OrderStatus.cancelled));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.filteredOrders.single.status, OrderStatus.cancelled);

    await bloc.close();
  });

  testWidgets('OrdersView switches Arabic tabs and opens order details', (
    tester,
  ) async {
    await pumpOrdersFromHome(tester, languageCode: 'ar');

    expect(find.byType(OrdersView), findsOneWidget);
    expect(find.text('جارية'), findsOneWidget);
    expect(find.text('مكتملة'), findsOneWidget);
    expect(find.text('ملغاة'), findsOneWidget);
    expect(find.text('حذاء أديداس'), findsOneWidget);
    expect(find.text('رقم الطلب #12584'), findsOneWidget);
    expect(find.text('500 ج.م'), findsOneWidget);
    expect(find.text('جاري'), findsOneWidget);
    expect(find.text('الطلب قيد التجهيز'), findsOneWidget);

    await tester.tap(find.text('مكتملة'));
    await tester.pumpAndSettle();
    expect(find.text('مكتمل'), findsOneWidget);
    expect(find.text('تم تسليم الطلب بنجاح'), findsOneWidget);

    await tester.tap(find.text('ملغاة'));
    await tester.pumpAndSettle();
    expect(find.text('ملغي'), findsOneWidget);
    expect(find.text('تم إلغاء الطلب'), findsOneWidget);

    await tester.tap(find.text('عرض التفاصيل'));
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailsSheet), findsOneWidget);
    expect(find.text('تفاصيل الطلب'), findsOneWidget);

    await tester.tap(find.text('إغلاق'));
    await tester.pumpAndSettle();
    expect(find.byType(OrderDetailsSheet), findsNothing);
  });

  testWidgets('OrdersView renders cleanly in English on small & large sizes', (
    tester,
  ) async {
    for (final size in const [Size(320, 568), Size(430, 932)]) {
      await pumpOrdersFromHome(tester, languageCode: 'en', surfaceSize: size);

      expect(find.text('My Orders'), findsOneWidget);
      expect(find.text('Current'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('View Details'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
