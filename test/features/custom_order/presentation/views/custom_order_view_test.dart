import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/custom_order/data/data_sources/local/mock_custom_order_local_data_source.dart';
import 'package:ordary/features/custom_order/data/repo/custom_order_repo_impl.dart';
import 'package:ordary/features/custom_order/domain/entities/custom_order_entity.dart';
import 'package:ordary/features/custom_order/domain/use_cases/custom_order_use_cases.dart';
import 'package:ordary/features/custom_order/presentation/manager/custom_order_bloc.dart';
import 'package:ordary/features/custom_order/presentation/manager/custom_order_event.dart';
import 'package:ordary/features/custom_order/presentation/manager/custom_order_state.dart';
import 'package:ordary/features/custom_order/presentation/views/custom_order_view.dart';
import 'package:ordary/features/home/presentation/views/home_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpCustomOrder(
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

    final homeText = languageCode == 'ar' ? 'طلب مخصوص' : 'Custom Order';
    await tester.tap(find.text(homeText));
    await tester.pumpAndSettle();
  }

  test('CustomOrderBloc loads defaults, toggles states, and submits', () async {
    const repo = CustomOrderRepoImpl(MockCustomOrderLocalDataSourceImpl());
    final bloc = CustomOrderBloc(
      getDefaultsUseCase: const GetCustomOrderDefaultsUseCase(repo),
      submitUseCase: const SubmitCustomOrderUseCase(repo),
    );

    bloc.add(const LoadCustomOrderDefaults());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.status, CustomOrderStatus.loaded);
    expect(bloc.state.defaults?.senderNameAr, 'محمد احمد');

    bloc.add(const SelectCustomOrderTab(CustomOrderTab.receiver));
    bloc.add(
      const SelectCustomOrderDestination(CustomOrderDestinationType.store),
    );
    bloc.add(const UpdatePickupAddress('Nasr City'));
    bloc.add(const UpdateDestinationAddress('Heliopolis'));
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(bloc.state.activeTab, CustomOrderTab.receiver);
    expect(bloc.state.destinationType, CustomOrderDestinationType.store);
    expect(bloc.state.pickupAddress, 'Nasr City');
    expect(bloc.state.destinationAddress, 'Heliopolis');

    bloc.add(
      const SubmitCustomOrderRequested(
        CustomOrderSubmissionEntity(
          senderName: 'Mohamed',
          senderPhone: '+2010644555423',
          pickupAddress: 'Nasr City',
          destinationType: CustomOrderDestinationType.store,
          receiverOrPlaceName: 'Metro',
          details: 'Milk',
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.status, CustomOrderStatus.submitted);

    bloc.add(const ResetCustomOrderFlow());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.activeTab, CustomOrderTab.sender);
    expect(bloc.state.destinationType, CustomOrderDestinationType.person);
    expect(bloc.state.pickupAddress, isNull);

    await bloc.close();
  });

  testWidgets('CustomOrderView walks sender, person, & store flows in Arabic', (
    tester,
  ) async {
    await pumpCustomOrder(tester, languageCode: 'ar');

    expect(find.byType(CustomOrderView), findsOneWidget);
    expect(find.text('اطلب'), findsOneWidget);
    expect(find.text('معلومات المرسل / اللي هيطلب'), findsOneWidget);
    expect(find.text('معلومات المستلم / المكان'), findsOneWidget);
    expect(find.text('محمد احمد'), findsOneWidget);
    expect(find.text('+20 10644555423'), findsOneWidget);
    expect(find.text('موقع الاستلام'), findsOneWidget);
    expect(find.text('حدد مكان استلام الطلب'), findsOneWidget);

    final viewContext = tester.element(find.byType(CustomOrderView));
    viewContext.read<CustomOrderBloc>().add(
      const UpdatePickupAddress('مدينة نصر، القاهرة'),
    );
    await tester.pumpAndSettle();
    expect(find.text('مدينة نصر، القاهرة'), findsOneWidget);

    await tester.tap(find.text('التالي'));
    await tester.pumpAndSettle();

    expect(find.text('اختر الوجهة المقصودة'), findsOneWidget);
    expect(find.text('شخص'), findsOneWidget);
    expect(find.text('مطعم / متجر'), findsOneWidget);
    expect(find.text('معلومات الشخص'), findsOneWidget);
    expect(find.text('معلومات المكان'), findsNothing);

    await tester.tap(find.text('مطعم / متجر'));
    await tester.pumpAndSettle();

    expect(find.text('معلومات المكان'), findsOneWidget);
    expect(find.text('موقع المكان'), findsOneWidget);
    expect(find.text('محتاج ايه؟'), findsOneWidget);

    await tester.tap(find.text('شخص'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'أحمد علي');
    await tester.enterText(fields.at(1), '01012345678');
    await tester.enterText(fields.at(2), 'استلم الطرد من الاستقبال');

    await tester.tap(find.text('حفظ ومتابعة'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeView), findsOneWidget);
    expect(find.text('تم حفظ طلبك المخصوص بنجاح'), findsOneWidget);
  });

  testWidgets(
    'CustomOrderView renders cleanly in English on small & large screens',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpCustomOrder(tester, languageCode: 'en', surfaceSize: size);

        expect(find.text('Custom Order'), findsOneWidget);
        expect(find.text('Sender / Requester Info'), findsOneWidget);
        expect(find.text('Pickup Location'), findsOneWidget);
        expect(find.text('Next'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
