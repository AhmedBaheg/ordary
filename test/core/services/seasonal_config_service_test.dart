import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ordary/core/assets/app_assets.dart';
import 'package:ordary/core/services/seasonal_app_icon_service.dart';
import 'package:ordary/core/services/seasonal_config_service.dart';
import 'package:ordary/core/services/seasonal_schedule_resolver.dart';

class _FakeRemoteConfig extends Fake implements FirebaseRemoteConfig {
  _FakeRemoteConfig({this.failFetch = false, this.failRead = false});

  final bool failFetch;
  final bool failRead;

  Map<String, Object> defaults = {};
  RemoteConfigSettings? capturedSettings;
  Map<String, Object> values = {};
  bool activated = false;

  @override
  Future<void> setDefaults(Map<String, dynamic> defaultParameters) async {
    defaults = defaultParameters.map((k, v) => MapEntry(k, v as Object));
  }

  @override
  Future<void> setConfigSettings(
    RemoteConfigSettings remoteConfigSettings,
  ) async {
    capturedSettings = remoteConfigSettings;
  }

  @override
  Future<bool> activate() async {
    activated = true;
    return true;
  }

  @override
  Future<bool> fetchAndActivate() async {
    if (failFetch) throw Exception('Offline');
    return true;
  }

  @override
  bool getBool(String key) {
    if (failRead) throw Exception('Read failed');
    return (values[key] ?? defaults[key] ?? false) as bool;
  }

  @override
  String getString(String key) {
    if (failRead) throw Exception('Read failed');
    return (values[key] ?? defaults[key] ?? '') as String;
  }
}

void main() {
  _FakeRemoteConfig baseRemoteConfig({
    bool enabled = true,
    String mode = SeasonalConfigService.modeAutomatic,
    String activeSeason = SeasonalScheduleResolver.defaultSeason,
    String schedule = '[]',
    String backgroundPath = AppAssets.brandingDirectory,
    bool failFetch = false,
  }) {
    return _FakeRemoteConfig(failFetch: failFetch)
      ..values = {
        SeasonalConfigService.seasonalEnabledKey: enabled,
        SeasonalConfigService.seasonalModeKey: mode,
        SeasonalConfigService.activeSeasonKey: activeSeason,
        SeasonalConfigService.seasonalScheduleKey: schedule,
        SeasonalConfigService.backgroundPathKey: backgroundPath,
      };
  }

  test('initialize preserves offline cached automatic schedule & defaults', () async {
    const cachedSchedule =
        '[{"season":"new_year","start_date":"2026-12-31","end_date":"2027-01-02"}]';
    final rc = _FakeRemoteConfig(failFetch: true)
      ..values = {
        SeasonalConfigService.seasonalEnabledKey: true,
        SeasonalConfigService.seasonalModeKey:
            SeasonalConfigService.modeAutomatic,
        SeasonalConfigService.seasonalScheduleKey: cachedSchedule,
      };
    final service = SeasonalConfigService(
      rc,
      nowProvider: () => DateTime(2027, 1, 1),
    );

    await service.initialize();

    expect(rc.activated, isTrue);
    expect(rc.defaults[SeasonalConfigService.seasonalEnabledKey], isFalse);
    expect(
      rc.defaults[SeasonalConfigService.seasonalModeKey],
      SeasonalConfigService.modeAutomatic,
    );
    expect(rc.defaults[SeasonalConfigService.activeSeasonKey], 'default');
    expect(
      rc.defaults[SeasonalConfigService.backgroundPathKey],
      AppAssets.brandingDirectory,
    );
    expect(rc.defaults[SeasonalConfigService.seasonalScheduleKey], '[]');
    expect(rc.capturedSettings?.minimumFetchInterval, Duration.zero);
    expect(service.activeSeason, 'new_year');
    expect(service.backgroundAsset, AppAssets.happyNewYearBg);
  });

  test('no hardcoded dates remain when Firebase schedule is empty', () {
    final rc = baseRemoteConfig(schedule: '[]');

    for (final date in [
      DateTime(2026, 12, 31),
      DateTime(2027, 1, 1),
      DateTime(2027, 1, 2),
      DateTime(2027, 2, 8),
      DateTime(2027, 3, 10),
      DateTime(2027, 5, 17),
    ]) {
      final service = SeasonalConfigService(rc, nowProvider: () => date);
      expect(service.activeSeason, SeasonalScheduleResolver.defaultSeason);
      expect(service.backgroundAsset, AppAssets.logoBackground);
    }
  });

  test('New Year activates only when configured in Firebase JSON', () {
    const schedule = '''
    [
      {"season": "new_year", "start_date": "2026-12-31", "end_date": "2027-01-02"}
    ]
    ''';
    final rc = baseRemoteConfig(
      schedule: schedule,
      backgroundPath: 'assets/branding',
    );

    SeasonalConfigService serviceOn(DateTime date) =>
        SeasonalConfigService(rc, nowProvider: () => date);

    expect(serviceOn(DateTime(2026, 12, 30)).activeSeason, 'default');
    expect(
      serviceOn(DateTime(2026, 12, 30)).backgroundAsset,
      AppAssets.logoBackground,
    );
    expect(serviceOn(DateTime(2026, 12, 31)).activeSeason, 'new_year');
    expect(
      serviceOn(DateTime(2026, 12, 31)).backgroundAsset,
      AppAssets.happyNewYearBg,
    );
    expect(
      serviceOn(DateTime(2027, 1, 1)).backgroundAsset,
      AppAssets.happyNewYearBg,
    );
    expect(
      serviceOn(DateTime(2027, 1, 2)).backgroundAsset,
      AppAssets.happyNewYearBg,
    );
    expect(serviceOn(DateTime(2027, 1, 3)).activeSeason, 'default');
    expect(
      serviceOn(DateTime(2027, 1, 3)).backgroundAsset,
      AppAssets.logoBackground,
    );
    // Does not auto-trigger in future years without Firebase JSON entry
    expect(
      serviceOn(DateTime(2027, 12, 31)).backgroundAsset,
      AppAssets.logoBackground,
    );
  });

  test(
    'Islamic occasions work only from Firebase JSON & respect boundaries',
    () {
      const schedule = '''
    [
      {"season": "ramadan", "start_date": "2027-02-08", "end_date": "2027-03-09"},
      {"season": "eid_fitr", "start_date": "2027-03-10", "end_date": "2027-03-12"},
      {"season": "eid_adha", "start_date": "2027-05-17", "end_date": "2027-05-20"}
    ]
    ''';
      final rc = baseRemoteConfig(schedule: schedule);

      SeasonalConfigService serviceAt(
        DateTime dt, {
        Map<String, String>? supported,
      }) => SeasonalConfigService(
        rc,
        nowProvider: () => dt,
        supportedSeasons: supported,
      );

      expect(serviceAt(DateTime(2027, 2, 7)).activeSeason, 'default');
      expect(serviceAt(DateTime(2027, 2, 8)).activeSeason, 'ramadan');
      expect(serviceAt(DateTime(2027, 3, 9)).activeSeason, 'ramadan');
      expect(serviceAt(DateTime(2027, 3, 10)).activeSeason, 'eid_fitr');
      expect(serviceAt(DateTime(2027, 3, 12)).activeSeason, 'eid_fitr');
      expect(serviceAt(DateTime(2027, 3, 13)).activeSeason, 'default');
      expect(serviceAt(DateTime(2027, 5, 16)).activeSeason, 'default');
      expect(serviceAt(DateTime(2027, 5, 17)).activeSeason, 'eid_adha');
      expect(serviceAt(DateTime(2027, 5, 20)).activeSeason, 'eid_adha');
      expect(serviceAt(DateTime(2027, 5, 21)).activeSeason, 'default');

      // Without a bundled asset in AppAssets, falls back to default background
      expect(
        serviceAt(DateTime(2027, 2, 8)).backgroundAsset,
        AppAssets.logoBackground,
      );

      // When configured asset is registered, resolves cleanly with base path
      expect(
        serviceAt(
          DateTime(2027, 2, 8),
          supported: {'ramadan': 'ramadan_bg.png'},
        ).backgroundAsset,
        'assets/branding/ramadan_bg.png',
      );
    },
  );

  test('disabled switch and manual override behave consistently', () {
    final disabled = baseRemoteConfig(
      enabled: false,
      mode: SeasonalConfigService.modeManual,
      activeSeason: 'new_year',
      schedule: '[{"season":"new_year","start_date":"2026-01-01","end_date":"2027-12-31"}]',
    );
    final disabledService = SeasonalConfigService(
      disabled,
      nowProvider: () => DateTime(2027, 1, 1),
    );
    expect(
      disabledService.activeSeason,
      SeasonalScheduleResolver.defaultSeason,
    );
    expect(disabledService.backgroundAsset, AppAssets.logoBackground);

    final manual = baseRemoteConfig(
      mode: SeasonalConfigService.modeManual,
      activeSeason: 'new_year',
      schedule: '[]',
    );
    final manualService = SeasonalConfigService(
      manual,
      nowProvider: () => DateTime(2026, 7, 15),
    );
    expect(manualService.activeSeason, 'new_year');
    expect(manualService.backgroundAsset, AppAssets.happyNewYearBg);

    manual.values[SeasonalConfigService.activeSeasonKey] = 'default';
    expect(manualService.activeSeason, 'default');
    expect(manualService.backgroundAsset, AppAssets.logoBackground);
  });

  test('invalid JSON or dates are safely ignored without crashing', () {
    for (final badSchedule in [
      '',
      'not valid json',
      '{"season":"ramadan"}',
      '[{"season":"","start_date":"2026-05-01","end_date":"2026-05-05"}]',
      '[{"season":"ramadan","start_date":"2026-05-10","end_date":"2026-05-05"}]',
      '[{"season":"ramadan","start_date":"2027-02-30","end_date":"2027-03-05"}]',
      '[{"season":123,"start_date":"2026-05-01","end_date":"2026-05-05"}]',
    ]) {
      final rc = baseRemoteConfig(schedule: badSchedule);
      final service = SeasonalConfigService(
        rc,
        nowProvider: () => DateTime(2026, 5, 6),
      );
      expect(service.activeSeason, SeasonalScheduleResolver.defaultSeason);
      expect(service.backgroundAsset, AppAssets.logoBackground);
    }

    // Invalid entries mixed with valid entry: invalid skipped, valid applies
    const mixed = '''
      [
        {"season": "bad", "start_date": "2027-02-30", "end_date": "2027-03-01"},
        {"season": "new_year", "start_date": "2026-12-31", "end_date": "2027-01-02"}
      ]
      ''';
    final mixedService = SeasonalConfigService(
      baseRemoteConfig(schedule: mixed),
      nowProvider: () => DateTime(2027, 1, 1),
    );
    expect(mixedService.activeSeason, 'new_year');
    expect(mixedService.backgroundAsset, AppAssets.happyNewYearBg);

    final failing = SeasonalConfigService(_FakeRemoteConfig(failRead: true));
    expect(failing.activeSeason, SeasonalScheduleResolver.defaultSeason);
    expect(failing.backgroundAsset, AppAssets.logoBackground);
  });

  test(
    'initialize and syncAppIcon synchronize launcher icon with schedule',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const iconChannel = MethodChannel('test/config_seasonal_icon');
      var currentNativeIcon = 'default';
      final setCalls = <String>[];

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(iconChannel, (call) async {
            if (call.method == 'getCurrentIcon') return currentNativeIcon;
            if (call.method == 'setAppIcon') {
              final icon = (call.arguments as Map)['icon'] as String;
              setCalls.add(icon);
              currentNativeIcon = icon;
              return true;
            }
            return null;
          });

      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(iconChannel, null);
      });

      final iconService = SeasonalAppIconService(
        channel: iconChannel,
        isSupportedPlatform: () => true,
      );
      final rc = baseRemoteConfig(
        schedule: '[{"season":"new_year","start_date":"2026-12-31","end_date":"2027-01-02"}]',
      );

      final activeService = SeasonalConfigService(
        rc,
        nowProvider: () => DateTime(2027, 1, 1),
        appIconService: iconService,
      );
      await activeService.initialize();
      expect(activeService.iconKey, AppAssets.happyNewYearIconKey);
      expect(setCalls, [AppAssets.happyNewYearIconKey]);

      // When disabled, syncAppIcon restores the default icon.
      rc.values[SeasonalConfigService.seasonalEnabledKey] = false;
      await activeService.syncAppIcon();
      expect(activeService.iconKey, AppAssets.defaultIconKey);
      expect(setCalls, [
        AppAssets.happyNewYearIconKey,
        AppAssets.defaultIconKey,
      ]);
    },
  );

  test(
    'initialize and syncAppIcon synchronize launcher icon with schedule',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      const iconChannel = MethodChannel('test/config_seasonal_icon');
      var currentNativeIcon = 'default';
      final setCalls = <String>[];

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(iconChannel, (call) async {
            if (call.method == 'getCurrentIcon') return currentNativeIcon;
            if (call.method == 'setAppIcon') {
              final icon = (call.arguments as Map)['icon'] as String;
              setCalls.add(icon);
              currentNativeIcon = icon;
              return true;
            }
            return null;
          });

      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(iconChannel, null);
      });

      final iconService = SeasonalAppIconService(
        channel: iconChannel,
        isSupportedPlatform: () => true,
      );
      final rc = baseRemoteConfig(
        schedule: '[{"season":"new_year","start_date":"2026-12-31","end_date":"2027-01-02"}]',
      );

      final activeService = SeasonalConfigService(
        rc,
        nowProvider: () => DateTime(2027, 1, 1),
        appIconService: iconService,
      );
      await activeService.initialize();
      expect(activeService.iconKey, AppAssets.happyNewYearIconKey);
      expect(setCalls, [AppAssets.happyNewYearIconKey]);

      // When disabled, syncAppIcon restores the default icon.
      rc.values[SeasonalConfigService.seasonalEnabledKey] = false;
      await activeService.syncAppIcon();
      expect(activeService.iconKey, AppAssets.defaultIconKey);
      expect(setCalls, [
        AppAssets.happyNewYearIconKey,
        AppAssets.defaultIconKey,
      ]);
    },
  );
}
