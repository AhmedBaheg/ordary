import '../../../../core/errors/result.dart';
import '../repositories/language_repository.dart';

/// Retrieves the saved language code or fallback default language.
class GetLanguageUseCase {
  const GetLanguageUseCase(this._repository);

  final LanguageRepository _repository;

  Future<Result<String>> call() {
    return _repository.getSavedLanguage();
  }

  bool hasSelectedLanguage() {
    return _repository.hasSelectedLanguage();
  }
}
