import '../../../../core/errors/result.dart';
import '../entities/selected_location_entity.dart';
import '../repositories/location_repository.dart';

/// Saves the confirmed delivery location locally.
class SaveSelectedLocationUseCase {
  const SaveSelectedLocationUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<void>> call(SelectedLocationEntity location) {
    return _repository.saveSelectedLocation(location);
  }
}
