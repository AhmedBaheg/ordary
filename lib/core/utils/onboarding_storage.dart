import 'package:shared_preferences/shared_preferences.dart';

/// Persists whether the user has completed onboarding and location permission.
abstract final class OnboardingStorage {
  static const String _hasSeenOnboardingKey = 'has_seen_onboarding';
  static const String _hasSeenLocationPermissionKey =
      'has_seen_location_permission';

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasSeenOnboardingKey) ?? false;
  }

  static Future<void> markOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasSeenOnboardingKey, true);
  }

  static Future<bool> hasSeenLocationPermission() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasSeenLocationPermissionKey) ?? false;
  }

  static Future<void> markLocationPermissionSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasSeenLocationPermissionKey, true);
  }
}
