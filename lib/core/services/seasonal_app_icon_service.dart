import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../assets/app_assets.dart';

/// Synchronizes the native Android/iOS launcher icon with the active seasonal key.
class SeasonalAppIconService {
  SeasonalAppIconService({
    MethodChannel? channel,
    bool Function()? isSupportedPlatform,
    Map<String, String>? seasonIconMap,
  }) : _channel = channel ?? const MethodChannel(channelName),
       _isSupportedPlatform = isSupportedPlatform ?? _defaultSupportedPlatform,
       _seasonIconMap = seasonIconMap ?? AppAssets.seasonalIconKeys;

  static const String channelName = 'com.example.ordary/seasonal_icon';

  final MethodChannel _channel;
  final bool Function() _isSupportedPlatform;
  final Map<String, String> _seasonIconMap;

  String? _lastAppliedIconKey;

  static bool _defaultSupportedPlatform() =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Maps a normalized seasonal key to its native launcher icon identifier.
  String resolveIconKey(String season) {
    final normalized = season.trim().toLowerCase();
    if (normalized.isEmpty) return AppAssets.defaultIconKey;
    return _seasonIconMap[normalized] ?? AppAssets.defaultIconKey;
  }

  /// Applies the launcher icon matching [season], skipping redundant updates
  /// and handling unsupported platforms or native failures safely.
  Future<void> syncForSeason(String season) async {
    if (!_isSupportedPlatform()) return;

    final targetKey = resolveIconKey(season);
    if (_lastAppliedIconKey == targetKey) return;

    try {
      final current = await _channel.invokeMethod<String>('getCurrentIcon');
      if (current == targetKey) {
        _lastAppliedIconKey = targetKey;
        return;
      }

      await _channel.invokeMethod<bool>('setAppIcon', {'icon': targetKey});
      _lastAppliedIconKey = targetKey;
    } on MissingPluginException {
      // Safe no-op when native channel is unavailable (e.g., tests/desktop).
    } on PlatformException {
      // Safe no-op so launcher icon errors never disrupt app startup.
    } catch (_) {
      // Preserve startup stability on unexpected platform channel errors.
    }
  }
}
