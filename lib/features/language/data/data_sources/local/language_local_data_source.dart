import '../../../../../core/localization/locale_storage.dart';

/// Local data source contract for reading and storing the selected locale.
abstract interface class LanguageLocalDataSource {
  Future<String?> getSavedLanguageCode();

  Future<void> saveLanguageCode(String languageCode);

  bool hasSelectedLanguage();
}

/// SharedPreferences-backed implementation of [LanguageLocalDataSource].
class LanguageLocalDataSourceImpl implements LanguageLocalDataSource {
  const LanguageLocalDataSourceImpl(this._localeStorage);

  final LocaleStorage _localeStorage;

  @override
  Future<String?> getSavedLanguageCode() async {
    return _localeStorage.savedLanguageCode;
  }

  @override
  Future<void> saveLanguageCode(String languageCode) {
    return _localeStorage.saveLanguageCode(languageCode);
  }

  @override
  bool hasSelectedLanguage() {
    return _localeStorage.hasSelectedLanguage;
  }
}
