import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../assets/app_assets.dart';

/// Synchronizes the native launcher icon with the active seasonal key.
class SeasonalAppIconService {
  SeasonalAppIconService({
    MethodChannel? channel,
    bool Function()? isSupportedPlatform,
    bool Function()? isDebugBuild,
    Map<String, String>? seasonIconMap,
  }) : _channel = channel ?? const MethodChannel(channelName),
       _isSupportedPlatform = isSupportedPlatform ?? _defaultSupportedPlatform,
       _isDebugBuild = isDebugBuild ?? _defaultIsDebugBuild,
       _seasonIconMap = seasonIconMap ?? AppAssets.seasonalIconKeys;

  static const String channelName = 'com.example.ordary/seasonal_icon';

  final MethodChannel _channel;
  final bool Function() _isSupportedPlatform;
  final bool Function() _isDebugBuild;
  final Map<String, String> _seasonIconMap;

  String? _lastAppliedIconKey;

  static bool _defaultSupportedPlatform() =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static bool _defaultIsDebugBuild() => kDebugMode;

  /// Maps a normalized seasonal key to its native launcher icon identifier.
  String resolveIconKey(String season) {
    final normalized = season.trim().toLowerCase();

    if (normalized.isEmpty) {
      return AppAssets.defaultIconKey;
    }

    return _seasonIconMap[normalized] ?? AppAssets.defaultIconKey;
  }

  /// Applies seasonal launcher icons in Release builds only.
  /// Debug always keeps the default launcher icon.

  Future<void> syncForSeason(String season) async {
    if (!_isSupportedPlatform() || _isDebugBuild()) {
      debugPrint('[SeasonalIcon] Skipped: unsupported platform or Debug');
      return;
    }

    final targetKey = resolveIconKey(season);

    debugPrint('[SeasonalIcon] Season received: $season');
    debugPrint('[SeasonalIcon] Target icon: $targetKey');

    if (_lastAppliedIconKey == targetKey) {
      debugPrint('[SeasonalIcon] Skipped: already applied in this instance');
      return;
    }

    try {
      final current = await _channel.invokeMethod<String>('getCurrentIcon');

      debugPrint('[SeasonalIcon] Native current icon: $current');

      if (current == targetKey) {
        _lastAppliedIconKey = targetKey;
        debugPrint('[SeasonalIcon] Icon already correct');
        return;
      }

      final result = await _channel.invokeMethod<bool>('setAppIcon', {
        'icon': targetKey,
      });

      debugPrint('[SeasonalIcon] Native switch result: $result');

      _lastAppliedIconKey = targetKey;
    } on MissingPluginException catch (e) {
      debugPrint('[SeasonalIcon] MissingPluginException: $e');
    } on PlatformException catch (e) {
      debugPrint('[SeasonalIcon] PlatformException: ${e.code} - ${e.message}');
    } catch (e, stackTrace) {
      debugPrint('[SeasonalIcon] Unexpected error: $e');
      debugPrint('$stackTrace');
    }
  }
}
