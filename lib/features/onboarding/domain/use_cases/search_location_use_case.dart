import '../../../../core/errors/result.dart';
import '../entities/selected_location_entity.dart';
import '../repositories/location_repository.dart';

/// Searches OpenStreetMap Nominatim for a location query.
class SearchLocationUseCase {
  const SearchLocationUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<SelectedLocationEntity>> call({
    required String query,
    required String languageCode,
  }) {
    return _repository.searchLocation(query: query, languageCode: languageCode);
  }
}
