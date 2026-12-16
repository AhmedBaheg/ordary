import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/assets/app_assets.dart';
import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/addresses/presentation/views/addresses_view.dart';
import 'package:ordary/features/conversations/data/data_sources/local/mock_conversations_local_data_source.dart';
import 'package:ordary/features/conversations/data/repo/conversations_repo_impl.dart';
import 'package:ordary/features/conversations/domain/use_cases/get_conversations_use_case.dart';
import 'package:ordary/features/conversations/presentation/manager/conversations_bloc.dart';
import 'package:ordary/features/conversations/presentation/manager/conversations_event.dart';
import 'package:ordary/features/conversations/presentation/views/conversations_view.dart';
import 'package:ordary/features/language/presentation/widgets/language_bottom_sheet.dart';
import 'package:ordary/features/referral/data/data_sources/local/mock_referral_local_data_source.dart';
import 'package:ordary/features/referral/data/repo/referral_repo_impl.dart';
import 'package:ordary/features/referral/domain/use_cases/get_referral_info_use_case.dart';
import 'package:ordary/features/referral/presentation/manager/referral_bloc.dart';
import 'package:ordary/features/referral/presentation/manager/referral_event.dart';
import 'package:ordary/features/referral/presentation/views/referral_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpRoute(
    WidgetTester tester, {
    required String route,
    String languageCode = 'ar',
    String? savedLocationJson,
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
      'selected_location': ?savedLocationJson,
    });
    final preferences = await SharedPreferences.getInstance();
    final router = AppRouter.createRouter()..go(route);

    await tester.pumpWidget(
      OrdaryApp(localeStorage: LocaleStorage(preferences), router: router),
    );
    await tester.pumpAndSettle();
  }

  test('ReferralBloc & ConversationsBloc load, search, & mark read', () async {
    const refRepo = ReferralRepoImpl(MockReferralLocalDataSourceImpl());
    final refBloc = ReferralBloc(const GetReferralInfoUseCase(refRepo));
    refBloc.add(const LoadReferralInfo());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(refBloc.state.info?.referralCode, 'IIDAC3BJY3');
    expect(refBloc.state.info?.rewardAmount, 5);
    await refBloc.close();

    const convRepo = ConversationsRepoImpl(
      MockConversationsLocalDataSourceImpl(),
    );
    final convBloc = ConversationsBloc(const GetConversationsUseCase(convRepo));
    convBloc.add(const LoadConversations());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(convBloc.state.filteredConversations.length, 2);

    convBloc.add(const SearchConversationsChanged('Mohamed'));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(convBloc.state.filteredConversations.length, 1);

    convBloc.add(const MarkConversationRead('conv_driver_mohamed'));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(convBloc.state.filteredConversations.first.unreadCount, 0);
    await convBloc.close();
  });

  testWidgets('LanguageBottomSheet switches language from ProfileMenuView', (
    tester,
  ) async {
    await pumpRoute(tester, route: Routes.profileMenu, languageCode: 'ar');
    expect(
      await rootBundle.loadString(AppAssets.checkWhiteIcon),
      contains('<svg'),
    );
    expect(await rootBundle.loadString(AppAssets.flagEgIcon), contains('<svg'));
    expect(await rootBundle.loadString(AppAssets.flagUkIcon), contains('<svg'));

    await tester.tap(find.text('اللغة'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageBottomSheet), findsOneWidget);
    expect(find.text('اختر لغتك للمتابعة'), findsOneWidget);
    expect(find.byType(SvgPicture), findsWidgets);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('تحديث'));
    await tester.pumpAndSettle();
    expect(find.byType(LanguageBottomSheet), findsNothing);
    expect(find.text('Language'), findsOneWidget);
  });

  testWidgets('ReferralView, AddressesView, & ConversationsView work in AR', (
    tester,
  ) async {
    await pumpRoute(tester, route: Routes.referral, languageCode: 'ar');
    expect(find.byType(ReferralView), findsOneWidget);
    expect(find.text('IIDAC3BJY3'), findsOneWidget);
    expect(find.text('دعوة واحدة = 5 ج.م'), findsOneWidget);
    await tester.tap(find.text('نسخ'));
    await tester.pumpAndSettle();
    expect(find.text('تم نسخ رمز الدعوة IIDAC3BJY3'), findsOneWidget);
    await tester.ensureVisible(find.text('كيف تعمل؟'));
    await tester.tap(find.text('كيف تعمل؟'));
    await tester.pumpAndSettle();
    expect(find.text('إغلاق'), findsOneWidget);

    await pumpRoute(tester, route: Routes.addresses, languageCode: 'ar');
    expect(find.byType(AddressesView), findsOneWidget);
    expect(find.text('لا يوجد عنوان محفوظ'), findsOneWidget);
    expect(find.text('إضافة عنوان'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpRoute(
      tester,
      route: Routes.addresses,
      languageCode: 'ar',
      savedLocationJson:
          '{"latitude":30.05,"longitude":31.33,"address":"مدينة نصر، القاهرة"}',
    );
    expect(find.text('مدينة نصر، القاهرة'), findsOneWidget);
    expect(find.text('تغيير العنوان'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await pumpRoute(tester, route: Routes.conversations, languageCode: 'ar');
    expect(find.byType(ConversationsView), findsOneWidget);
    expect(find.text('متجر بي إم'), findsOneWidget);
    expect(find.text('Mohamed'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('Mohamed'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Mohamed');
    await tester.pumpAndSettle();
    expect(find.text('متجر بي إم'), findsNothing);

    await tester.tap(find.text('الدردشة مع KOTTY'));
    await tester.pumpAndSettle();
    expect(find.text('تم بدء المحادثة مع خدمة عملاء KOTTY'), findsOneWidget);
  });

  testWidgets('Account extras render cleanly in EN across mobile sizes', (
    tester,
  ) async {
    for (final route in [
      Routes.referral,
      Routes.addresses,
      Routes.conversations,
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
  });
}
