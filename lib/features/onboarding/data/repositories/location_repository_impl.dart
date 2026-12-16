import '../../../../core/errors/result.dart';
import '../../domain/entities/selected_location_entity.dart';
import '../../domain/repositories/location_repository.dart';
import '../data_sources/local/location_local_data_source.dart';
import '../data_sources/remote/location_remote_data_source.dart';
import '../models/location_model.dart';

/// Repository coordinating device GPS, local persistence, and OpenStreetMap API.
class LocationRepositoryImpl implements LocationRepository {
  const LocationRepositoryImpl({
    required this._localDataSource,
    required this._remoteDataSource,
  });

  final LocationLocalDataSource _localDataSource;
  final LocationRemoteDataSource _remoteDataSource;

  @override
  Future<Result<SelectedLocationEntity>> getCurrentLocation({
    required String languageCode,
  }) async {
    try {
      final coords = await _localDataSource.getCurrentCoordinates();
      var address = '';
      try {
        address = await _remoteDataSource.reverseGeocode(
          latitude: coords.latitude,
          longitude: coords.longitude,
          languageCode: languageCode,
        );
      } catch (_) {
        // Keep coordinates even if reverse-geocoding fails offline.
      }
      return Success(
        LocationModel(
          latitude: coords.latitude,
          longitude: coords.longitude,
          address: address,
        ),
      );
    } on LocationAccessException catch (error) {
      return Failure(error.code);
    } catch (_) {
      return const Failure(LocationErrorCodes.lookupFailed);
    }
  }

  @override
  Future<Result<String>> reverseGeocode({
    required double latitude,
    required double longitude,
    required String languageCode,
  }) async {
    try {
      final address = await _remoteDataSource.reverseGeocode(
        latitude: latitude,
        longitude: longitude,
        languageCode: languageCode,
      );
      return Success(address);
    } catch (_) {
      return const Failure(LocationErrorCodes.lookupFailed);
    }
  }

  @override
  Future<Result<SelectedLocationEntity>> searchLocation({
    required String query,
    required String languageCode,
  }) async {
    try {
      final location = await _remoteDataSource.searchLocation(
        query: query,
        languageCode: languageCode,
      );
      return Success(location);
    } catch (_) {
      return const Failure(LocationErrorCodes.lookupFailed);
    }
  }

  @override
  Future<Result<void>> saveSelectedLocation(
    SelectedLocationEntity location,
  ) async {
    try {
      await _localDataSource.saveSelectedLocation(
        LocationModel.fromEntity(location),
      );
      return const Success(null);
    } catch (_) {
      return const Failure(LocationErrorCodes.lookupFailed);
    }
  }

  @override
  Future<Result<SelectedLocationEntity?>> getSavedLocation() async {
    try {
      final saved = await _localDataSource.getSavedLocation();
      return Success(saved);
    } catch (_) {
      return const Failure(LocationErrorCodes.lookupFailed);
    }
  }
}
