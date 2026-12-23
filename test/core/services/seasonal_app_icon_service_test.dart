import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ordary/core/assets/app_assets.dart';
import 'package:ordary/core/services/seasonal_app_icon_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('test/seasonal_icon');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('resolveIconKey maps known seasons and falls back to default', () {
    final service = SeasonalAppIconService(channel: channel);

    expect(service.resolveIconKey('default'), AppAssets.defaultIconKey);
    expect(service.resolveIconKey('new_year'), AppAssets.happyNewYearIconKey);
    expect(
      service.resolveIconKey('HAPPY_NEW_YEAR'),
      AppAssets.happyNewYearIconKey,
    );
    expect(service.resolveIconKey('ramadan'), AppAssets.defaultIconKey);
    expect(service.resolveIconKey(''), AppAssets.defaultIconKey);
  });

  test('syncForSeason updates native icon and skips duplicate calls', () async {
    final calls = <MethodCall>[];
    var nativeIcon = 'default';

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          if (call.method == 'getCurrentIcon') return nativeIcon;
          if (call.method == 'setAppIcon') {
            final args = call.arguments as Map<dynamic, dynamic>;
            nativeIcon = args['icon'] as String;
            return true;
          }
          return null;
        });

    final service = SeasonalAppIconService(
      channel: channel,
      isSupportedPlatform: () => true,
      isDebugBuild: () => false,
    );

    // Already on default natively: should not call setAppIcon.
    await service.syncForSeason('default');
    expect(calls.map((c) => c.method), ['getCurrentIcon']);

    // Duplicate default sync in same session: zero channel calls.
    calls.clear();
    await service.syncForSeason('default');
    expect(calls, isEmpty);

    // Switch to new_year: updates native icon once.
    await service.syncForSeason('new_year');
    expect(calls.map((c) => c.method), ['getCurrentIcon', 'setAppIcon']);
    expect(
      (calls.last.arguments as Map)['icon'],
      AppAssets.happyNewYearIconKey,
    );
    expect(nativeIcon, AppAssets.happyNewYearIconKey);

    // Alias 'happy_new_year' resolves to same icon key -> skipped cleanly.
    calls.clear();
    await service.syncForSeason('happy_new_year');
    expect(calls, isEmpty);

    // Restoring default updates back to default icon.
    await service.syncForSeason('default');
    expect(calls.map((c) => c.method), ['getCurrentIcon', 'setAppIcon']);
    expect((calls.last.arguments as Map)['icon'], AppAssets.defaultIconKey);
    expect(nativeIcon, AppAssets.defaultIconKey);
  });

  test('unsupported platform and native errors fail safely', () async {
    final calls = <MethodCall>[];

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          throw PlatformException(code: 'ICON_SWITCH_FAILED');
        });

    final unsupported = SeasonalAppIconService(
      channel: channel,
      isSupportedPlatform: () => false,
      isDebugBuild: () => false,
    );
    await unsupported.syncForSeason('new_year');
    expect(calls, isEmpty);

    final failing = SeasonalAppIconService(
      channel: channel,
      isSupportedPlatform: () => true,
      isDebugBuild: () => false,
    );
    await expectLater(failing.syncForSeason('new_year'), completes);
    expect(calls.length, 1);

    // MissingPluginException on unmocked channel completes cleanly.
    final unmocked = SeasonalAppIconService(
      channel: const MethodChannel('test/unmocked_seasonal_icon'),
      isSupportedPlatform: () => true,
      isDebugBuild: () => false,
    );
    await expectLater(unmocked.syncForSeason('new_year'), completes);
  });

  test('debug build skips native switching cleanly', () async {
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return true;
        });

    final debugService = SeasonalAppIconService(
      channel: channel,
      isSupportedPlatform: () => true,
    );
    await debugService.syncForSeason('new_year');
    expect(calls, isEmpty);
  });
}
