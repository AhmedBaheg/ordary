import '../../../../core/errors/result.dart';
import '../repositories/language_repository.dart';

/// Persists a newly selected language code.
class ChangeLanguageUseCase {
  const ChangeLanguageUseCase(this._repository);

  final LanguageRepository _repository;

  Future<Result<void>> call(String languageCode) {
    return _repository.changeLanguage(languageCode);
  }
}
