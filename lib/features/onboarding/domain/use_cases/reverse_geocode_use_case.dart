import '../../../../core/errors/result.dart';
import '../repositories/location_repository.dart';

/// Resolves a readable address from coordinates using OpenStreetMap Nominatim.
class ReverseGeocodeUseCase {
  const ReverseGeocodeUseCase(this._repository);

  final LocationRepository _repository;

  Future<Result<String>> call({
    required double latitude,
    required double longitude,
    required String languageCode,
  }) {
    return _repository.reverseGeocode(
      latitude: latitude,
      longitude: longitude,
      languageCode: languageCode,
    );
  }
}
