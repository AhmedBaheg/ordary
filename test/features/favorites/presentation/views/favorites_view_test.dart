import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/features/auth/presentation/views/login_view.dart';
import 'package:ordary/features/favorites/data/data_sources/local/mock_favorites_local_data_source.dart';
import 'package:ordary/features/favorites/data/repo/favorites_repo_impl.dart';
import 'package:ordary/features/favorites/domain/entities/favorite_entity.dart';
import 'package:ordary/features/favorites/domain/use_cases/get_favorites_use_case.dart';
import 'package:ordary/features/favorites/presentation/manager/favorites_bloc.dart';
import 'package:ordary/features/favorites/presentation/manager/favorites_event.dart';
import 'package:ordary/features/favorites/presentation/views/favorites_view.dart';
import 'package:ordary/main.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpFavoritesFromHome(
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

    final navLabel = languageCode == 'ar' ? 'المفضلة' : 'Favorites';
    await tester.tap(find.text(navLabel));
    await tester.pumpAndSettle();
  }

  test('FavoritesBloc loads, switches tabs, and removes items', () async {
    final bloc = FavoritesBloc(
      getFavoritesUseCase: const GetFavoritesUseCase(
        FavoritesRepoImpl(MockFavoritesLocalDataSourceImpl()),
      ),
    );

    bloc.add(const LoadFavorites());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.isLoaded, isTrue);
    expect(bloc.state.filteredItems.single.id, 'fav_product_1');

    bloc.add(const SelectFavoritesTab(FavoritesTab.stores));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.filteredItems.single.id, 'fav_store_1');

    bloc.add(const RemoveFavoriteItem('fav_store_1'));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.filteredItems, isEmpty);

    await bloc.close();
  });

  testWidgets(
    'FavoritesView displays guest prompt, login CTA, & logged-in tabs',
    (tester) async {
      await pumpFavoritesFromHome(tester, languageCode: 'ar');

      expect(find.byType(FavoritesView), findsOneWidget);
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      expect(find.text('سجل دخولك أولاً'), findsOneWidget);
      expect(find.text('إنشاء حساب جديد'), findsOneWidget);

      final favContext = tester.element(find.byType(FavoritesView));
      favContext.read<FavoritesBloc>().add(
        const SetFavoritesAuthOverride(true),
      );
      await tester.pumpAndSettle();

      expect(find.text('كروسان شوكولاتة'), findsOneWidget);
      expect(find.text('مخبوزات • 200 جرام'), findsOneWidget);
      expect(find.text('180 ج.م'), findsOneWidget);

      await tester.tap(find.text('المتاجر'));
      await tester.pumpAndSettle();
      expect(find.text('متجر بي إم'), findsOneWidget);
      expect(find.text('4.5 ★ • متجر'), findsOneWidget);
      expect(find.text('مفتوح الآن'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.favorite).first);
      await tester.pumpAndSettle();
      expect(find.text('لا توجد متاجر مفضلة حالياً'), findsOneWidget);

      favContext.read<FavoritesBloc>().add(
        const SetFavoritesAuthOverride(false),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('تسجيل الدخول'));
      await tester.pumpAndSettle();
      expect(find.byType(LoginView), findsOneWidget);
    },
  );

  testWidgets(
    'FavoritesView renders cleanly in English on small & large sizes',
    (tester) async {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpFavoritesFromHome(
          tester,
          languageCode: 'en',
          surfaceSize: size,
        );

        expect(find.text('Favorites'), findsWidgets);
        expect(find.text('Sign in first'), findsOneWidget);
        expect(find.text('Products'), findsOneWidget);
        expect(find.text('Stores'), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );
}
