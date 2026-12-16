import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/rewards/data/data_sources/local/mock_rewards_local_data_source.dart';
import 'package:ordary/features/rewards/data/repo/rewards_repo_impl.dart';
import 'package:ordary/features/rewards/domain/entities/rewards_entity.dart';
import 'package:ordary/features/rewards/domain/use_cases/rewards_use_cases.dart';
import 'package:ordary/features/rewards/presentation/manager/rewards_bloc.dart';
import 'package:ordary/features/rewards/presentation/manager/rewards_event.dart';
import 'package:ordary/features/rewards/presentation/manager/rewards_state.dart';
import 'package:ordary/features/rewards/presentation/views/coupons_view.dart';
import 'package:ordary/features/rewards/presentation/views/points_view.dart';
import 'package:ordary/features/rewards/presentation/views/wallet_view.dart';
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

  test(
    'RewardsBloc loads, converts points, filters wallet, & applies codes',
    () async {
      const repo = RewardsRepoImpl(MockRewardsLocalDataSourceImpl());
      final bloc = RewardsBloc(
        getOverviewUseCase: const GetRewardsOverviewUseCase(repo),
        convertPointsUseCase: const ConvertPointsUseCase(repo),
        applyCouponUseCase: const ApplyRewardCouponUseCase(repo),
      );

      bloc.add(const LoadRewardsOverview());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.points, 273);
      expect(bloc.state.pointHistory.length, 5);
      expect(bloc.state.walletBalance, 0);
      expect(bloc.state.coupons.length, 2);

      bloc.add(const ConvertPointsRequested());
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.points, 0);
      expect(bloc.state.walletBalance, 273);
      expect(bloc.state.filteredTransactions.length, 1);

      bloc.add(const SelectWalletFilter(WalletFilterType.debit));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.filteredTransactions, isEmpty);

      bloc.add(const ApplyCouponRequested('kotty20'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.appliedCouponCode, 'KOTTY20');
      expect(bloc.state.feedback, RewardsFeedback.couponApplied);

      bloc.add(const ApplyCouponRequested('BADCODE'));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(bloc.state.feedback, RewardsFeedback.couponInvalid);

      await bloc.close();
    },
  );

  testWidgets('PointsView, WalletView, & CouponsView render & interact in AR', (
    tester,
  ) async {
    await pumpRoute(tester, route: Routes.wallet, languageCode: 'ar');
    expect(find.byType(WalletView), findsOneWidget);
    expect(find.text('0 ج.م'), findsOneWidget);
    expect(find.text('لا توجد بيانات'), findsOneWidget);
    expect(find.text('ستظهر معاملات المحفظة هنا'), findsOneWidget);

    await pumpRoute(tester, route: Routes.points, languageCode: 'ar');
    expect(find.byType(PointsView), findsOneWidget);
    expect(find.text('273'), findsOneWidget);
    expect(find.text('رقم الطلب #101334'), findsOneWidget);
    expect(find.text('ائتمان'), findsNWidgets(5));

    await tester.tap(find.text('تحويل إلى رصيد المحفظة'));
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);
    expect(find.text('تم تحويل النقاط إلى المحفظة بنجاح'), findsOneWidget);

    await pumpRoute(tester, route: Routes.coupons, languageCode: 'ar');
    expect(find.byType(CouponsView), findsOneWidget);
    expect(find.text('وفر أكثر مع KOTTY'), findsOneWidget);
    expect(find.text('KOTTY20'), findsOneWidget);
    expect(find.text('FIRST25'), findsOneWidget);

    await tester.tap(find.text('نسخ الكود').first);
    await tester.pumpAndSettle();
    expect(find.text('تم نسخ الكود KOTTY20'), findsOneWidget);

    await tester.tap(find.text('تطبيق'));
    await tester.pumpAndSettle();
    expect(find.text('تم تطبيق كوبون الخصم'), findsOneWidget);
  });

  testWidgets(
    'Rewards screens render cleanly in English on small & large sizes',
    (tester) async {
      for (final route in [Routes.points, Routes.wallet, Routes.coupons]) {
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
}
