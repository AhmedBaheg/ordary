import 'package:shared_preferences/shared_preferences.dart';

/// Persists the user's selected locale and first-launch language state.
class LocaleStorage {
  LocaleStorage(this._preferences);

  final SharedPreferences _preferences;

  static const String _languageCodeKey = 'selected_language_code';
  static const String _hasSelectedLanguageKey = 'has_selected_language';

  String? get savedLanguageCode => _preferences.getString(_languageCodeKey);

  bool get hasSelectedLanguage =>
      _preferences.getBool(_hasSelectedLanguageKey) ?? false;

  Future<void> saveLanguageCode(String languageCode) async {
    await _preferences.setString(_languageCodeKey, languageCode);
    await _preferences.setBool(_hasSelectedLanguageKey, true);
  }
}
