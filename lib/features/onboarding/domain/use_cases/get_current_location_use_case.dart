import '../../../../core/errors/result.dart';
import '../entities/selected_location_entity.dart';
import '../repositories/location_repository.dart';

/// Requests permission if needed and resolves the user's current GPS position.
class GetCurrentLocationUseCase {
  const GetCurrentLocationUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<SelectedLocationEntity>> call({required String languageCode}) {
    return _repository.getCurrentLocation(languageCode: languageCode);
  }
}
