import '../../../../core/errors/result.dart';

/// Contract for persisting and retrieving the selected application language.
abstract interface class LanguageRepository {
  Future<Result<String>> getSavedLanguage();

  Future<Result<void>> changeLanguage(String languageCode);

  bool hasSelectedLanguage();
}
