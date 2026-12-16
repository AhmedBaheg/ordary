import '../../../../core/errors/result.dart';
import '../entities/selected_location_entity.dart';
import '../repositories/location_repository.dart';

/// Loads any previously persisted delivery location from local storage.
class GetSavedLocationUseCase {
  const GetSavedLocationUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<SelectedLocationEntity?>> call() =>
      _repository.getSavedLocation();
}
