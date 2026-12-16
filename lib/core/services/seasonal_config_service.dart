import 'package:firebase_remote_config/firebase_remote_config.dart';

import '../assets/app_assets.dart';
import 'seasonal_app_icon_service.dart';
import 'seasonal_schedule_resolver.dart';

/// Fetches and resolves seasonal splash branding via Firebase Remote Config.
class SeasonalConfigService {
  SeasonalConfigService(
    this._remoteConfig, {
    DateTime Function()? nowProvider,
    Map<String, String>? supportedSeasons,
    SeasonalScheduleResolver? scheduleResolver,
    SeasonalAppIconService? appIconService,
  }) : _nowProvider = nowProvider ?? SeasonalScheduleResolver.defaultEgyptToday,
       _supportedSeasons = supportedSeasons ?? AppAssets.seasonalBackgrounds,
       _scheduleResolver = scheduleResolver ?? const SeasonalScheduleResolver(),
       _appIconService = appIconService ?? SeasonalAppIconService();

  static const String seasonalEnabledKey = 'seasonal_enabled';
  static const String seasonalModeKey = 'seasonal_mode';
  static const String activeSeasonKey = 'active_season';
  static const String backgroundPathKey = 'seasonal_background_path';
  static const String seasonalScheduleKey = 'seasonal_schedule';

  static const String modeAutomatic = 'automatic';
  static const String modeManual = 'manual';

  final FirebaseRemoteConfig _remoteConfig;
  final DateTime Function() _nowProvider;
  final Map<String, String> _supportedSeasons;
  final SeasonalScheduleResolver _scheduleResolver;
  final SeasonalAppIconService _appIconService;

  /// Sets defaults, applies fetch settings, safely activates config, and
  /// synchronizes the native launcher icon with the resolved season.
  Future<void> initialize() async {
    try {
      await _remoteConfig.setDefaults({
        seasonalEnabledKey: false,
        seasonalModeKey: modeAutomatic,
        activeSeasonKey: SeasonalScheduleResolver.defaultSeason,
        backgroundPathKey: AppAssets.brandingDirectory,
        seasonalScheduleKey: '[]',
      });
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 5),
          minimumFetchInterval: Duration.zero,
        ),
      );
      await _remoteConfig.activate();
      await _remoteConfig.fetchAndActivate();
    } catch (_) {
      // Fall back silently to last activated or default configuration offline.
    }
    await syncAppIcon();
  }

  /// Resolves the active launcher icon identifier matching [activeSeason].
  String get iconKey => _appIconService.resolveIconKey(activeSeason);

  /// Updates the native launcher icon if the active occasion changed.
  Future<void> syncAppIcon() => _appIconService.syncForSeason(activeSeason);

  /// Resolves the active occasion key using manual override or date schedule.
  String get activeSeason {
    try {
      if (!_remoteConfig.getBool(seasonalEnabledKey)) {
        return SeasonalScheduleResolver.defaultSeason;
      }
      final mode = _remoteConfig
          .getString(seasonalModeKey)
          .trim()
          .toLowerCase();
      if (mode == modeManual) {
        final manual = _remoteConfig
            .getString(activeSeasonKey)
            .trim()
            .toLowerCase();
        return manual.isEmpty ? SeasonalScheduleResolver.defaultSeason : manual;
      }
      return _scheduleResolver.resolveSeason(
        now: _nowProvider(),
        scheduleJson: _remoteConfig.getString(seasonalScheduleKey),
      );
    } catch (_) {
      return SeasonalScheduleResolver.defaultSeason;
    }
  }

  /// Resolves the active splash background asset path with safe fallback.
  String get backgroundAsset {
    try {
      final season = activeSeason;
      if (season == SeasonalScheduleResolver.defaultSeason) {
        return AppAssets.logoBackground;
      }

      final mappedAsset = _supportedSeasons[season];
      if (mappedAsset == null || mappedAsset.isEmpty) {
        return AppAssets.logoBackground;
      }

      final fileName = mappedAsset.split('/').last;
      final rawDirectory = _remoteConfig.getString(backgroundPathKey).trim();
      final directory = rawDirectory.isEmpty
          ? AppAssets.brandingDirectory
          : (rawDirectory.endsWith('/') ? rawDirectory : '$rawDirectory/');

      return '$directory$fileName';
    } catch (_) {
      return AppAssets.logoBackground;
    }
  }
}
