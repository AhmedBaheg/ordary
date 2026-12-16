import '../../../../core/errors/result.dart';
import '../entities/selected_location_entity.dart';

/// Error codes returned inside [Failure] by location operations.
abstract final class LocationErrorCodes {
  static const String serviceDisabled = 'location_service_disabled';
  static const String permissionDenied = 'location_permission_denied';
  static const String lookupFailed = 'location_lookup_failed';
}

/// Domain contract for GPS location, OpenStreetMap geocoding, and persistence.
abstract interface class LocationRepository {
  Future<Result<SelectedLocationEntity>> getCurrentLocation({
    required String languageCode,
  });

  Future<Result<String>> reverseGeocode({
    required double latitude,
    required double longitude,
    required String languageCode,
  });

  Future<Result<SelectedLocationEntity>> searchLocation({
    required String query,
    required String languageCode,
  });

  Future<Result<void>> saveSelectedLocation(SelectedLocationEntity location);

  Future<Result<SelectedLocationEntity?>> getSavedLocation();
}
