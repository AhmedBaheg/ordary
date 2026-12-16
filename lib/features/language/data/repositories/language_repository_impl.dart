import '../../../../core/errors/result.dart';
import '../../domain/repositories/language_repository.dart';
import '../data_sources/local/language_local_data_source.dart';

/// Repository implementation delegating language persistence to local storage.
class LanguageRepositoryImpl implements LanguageRepository {
  const LanguageRepositoryImpl(
    this._localDataSource, {
    this.defaultLanguageCode = 'ar',
  });

  final LanguageLocalDataSource _localDataSource;
  final String defaultLanguageCode;

  @override
  Future<Result<String>> getSavedLanguage() async {
    try {
      final code = await _localDataSource.getSavedLanguageCode();
      return Success(code ?? defaultLanguageCode);
    } catch (error) {
      return Failure(error.toString());
    }
  }

  @override
  Future<Result<void>> changeLanguage(String languageCode) async {
    try {
      await _localDataSource.saveLanguageCode(languageCode);
      return const Success(null);
    } catch (error) {
      return Failure(error.toString());
    }
  }

  @override
  bool hasSelectedLanguage() {
    return _localDataSource.hasSelectedLanguage();
  }
}
