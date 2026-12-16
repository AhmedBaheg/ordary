import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ordary/core/errors/result.dart';
import 'package:ordary/core/localization/locale_storage.dart';
import 'package:ordary/core/routing/app_router.dart';
import 'package:ordary/core/routing/routes.dart';
import 'package:ordary/core/utils/onboarding_storage.dart';
import 'package:ordary/features/home/presentation/views/home_view.dart';
import 'package:ordary/features/onboarding/domain/entities/selected_location_entity.dart';
import 'package:ordary/features/onboarding/domain/repositories/location_repository.dart';
import 'package:ordary/features/onboarding/domain/use_cases/get_current_location_use_case.dart';
import 'package:ordary/features/onboarding/domain/use_cases/reverse_geocode_use_case.dart';
import 'package:ordary/features/onboarding/domain/use_cases/save_selected_location_use_case.dart';
import 'package:ordary/features/onboarding/domain/use_cases/search_location_use_case.dart';
import 'package:ordary/features/onboarding/presentation/manager/location_bloc.dart';
import 'package:ordary/features/onboarding/presentation/views/cairo_location_picker_view.dart';
import 'package:ordary/features/onboarding/presentation/views/location_permission_view.dart';
import 'package:ordary/main.dart';

// Minimal 1x1 transparent PNG to keep FlutterMap tiles offline during tests.
final _transparentPng = Uint8List.fromList([
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0A,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x63,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
]);

class _FakeTileProvider extends TileProvider {
  @override
  ImageProvider<Object> getImage(
    TileCoordinates coordinates,
    TileLayer options,
  ) {
    return MemoryImage(_transparentPng);
  }
}

class _StubLocationRepository implements LocationRepository {
  bool denyPermission = false;
  SelectedLocationEntity? savedLocation;

  @override
  Future<Result<SelectedLocationEntity>> getCurrentLocation({
    required String languageCode,
  }) async {
    if (denyPermission) {
      return const Failure(LocationErrorCodes.permissionDenied);
    }
    return const Success(
      SelectedLocationEntity(
        latitude: 30.0561,
        longitude: 31.3301,
        address: 'مدينة نصر، القاهرة، مصر',
      ),
    );
  }

  @override
  Future<Result<String>> reverseGeocode({
    required double latitude,
    required double longitude,
    required String languageCode,
  }) async {
    return const Success('الزمالك، القاهرة، مصر');
  }

  @override
  Future<Result<SelectedLocationEntity>> searchLocation({
    required String query,
    required String languageCode,
  }) async {
    return const Success(
      SelectedLocationEntity(
        latitude: 29.9602,
        longitude: 31.2569,
        address: 'المعادي، القاهرة، مصر',
      ),
    );
  }

  @override
  Future<Result<void>> saveSelectedLocation(
    SelectedLocationEntity location,
  ) async {
    savedLocation = location;
    return const Success(null);
  }

  @override
  Future<Result<SelectedLocationEntity?>> getSavedLocation() async {
    return Success(savedLocation);
  }
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<_StubLocationRepository> pumpLocationRoute(
    WidgetTester tester,
    String route, {
    String languageCode = 'ar',
    bool denyPermission = false,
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
      'has_seen_onboarding': true,
    });
    final preferences = await SharedPreferences.getInstance();
    final repo = _StubLocationRepository()..denyPermission = denyPermission;
    final router = AppRouter.createRouter(mapTileProvider: _FakeTileProvider())
      ..go(route);

    await tester.pumpWidget(
      OrdaryApp(
        localeStorage: LocaleStorage(preferences),
        router: router,
        locationRepository: repo,
      ),
    );
    await tester.pumpAndSettle();
    return repo;
  }

  test('LocationBloc updates location on GPS, search, and save', () async {
    final repo = _StubLocationRepository();
    final bloc = LocationBloc(
      getCurrentLocationUseCase: GetCurrentLocationUseCase(repo),
      reverseGeocodeUseCase: ReverseGeocodeUseCase(repo),
      searchLocationUseCase: SearchLocationUseCase(repo),
      saveSelectedLocationUseCase: SaveSelectedLocationUseCase(repo),
    );

    bloc.add(const RequestCurrentLocation(languageCode: 'ar'));
    await pumpEventQueue();
    expect(bloc.state.status, LocationStatus.ready);
    expect(bloc.state.location.address, 'مدينة نصر، القاهرة، مصر');

    bloc.add(const SearchLocationRequested(query: 'Maadi', languageCode: 'ar'));
    await pumpEventQueue();
    expect(bloc.state.location.address, 'المعادي، القاهرة، مصر');

    bloc.add(const ConfirmLocationSelection());
    await pumpEventQueue();
    expect(bloc.state.status, LocationStatus.saved);
    expect(repo.savedLocation?.address, 'المعادي، القاهرة، مصر');

    await bloc.close();
  });

  testWidgets('LocationPermissionView allows -> CairoLocationPickerView', (
    tester,
  ) async {
    final repo = await pumpLocationRoute(tester, Routes.locationPermission);

    expect(find.byType(LocationPermissionView), findsOneWidget);
    expect(find.text('السماح بالموقع'), findsOneWidget);
    expect(find.text('موقعك الحالي'), findsOneWidget);

    await tester.tap(find.text('السماح بالوصول للموقع'));
    await tester.pumpAndSettle();

    expect(await OnboardingStorage.hasSeenLocationPermission(), isTrue);
    expect(find.byType(CairoLocationPickerView), findsOneWidget);
    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.text('مدينة نصر، القاهرة، مصر'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'المعادي');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('المعادي، القاهرة، مصر'), findsOneWidget);

    await tester.tap(find.text('اختار الموقع'));
    await tester.pumpAndSettle();
    expect(repo.savedLocation?.address, 'المعادي، القاهرة، مصر');
    expect(find.byType(HomeView), findsOneWidget);
    expect(find.text('المعادي، القاهرة، مصر'), findsOneWidget);
  });

  testWidgets('LocationPermissionView Not now skips to HomeView', (
    tester,
  ) async {
    await pumpLocationRoute(tester, Routes.locationPermission);

    await tester.tap(find.text('ليس الآن'));
    await tester.pumpAndSettle();

    expect(await OnboardingStorage.hasSeenLocationPermission(), isTrue);
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('Location screens render cleanly on small & large sizes', (
    tester,
  ) async {
    for (final route in const [
      Routes.locationPermission,
      Routes.locationPicker,
    ]) {
      for (final size in const [Size(320, 568), Size(430, 932)]) {
        await pumpLocationRoute(
          tester,
          route,
          languageCode: 'en',
          surfaceSize: size,
        );
        expect(tester.takeException(), isNull);
      }
    }
  });
}
