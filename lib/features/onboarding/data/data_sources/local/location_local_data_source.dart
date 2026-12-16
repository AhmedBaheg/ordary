import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/repositories/location_repository.dart';
import '../../models/location_model.dart';

/// Thrown when device GPS or location permission is unavailable.
class LocationAccessException implements Exception {
  const LocationAccessException(this.code);

  final String code;
}

/// Local data source handling device GPS permission/position and SharedPreferences.
abstract interface class LocationLocalDataSource {
  Future<({double latitude, double longitude})> getCurrentCoordinates();

  Future<void> saveSelectedLocation(LocationModel location);

  Future<LocationModel?> getSavedLocation();
}

/// Default implementation using [Geolocator] and [SharedPreferences].
class LocationLocalDataSourceImpl implements LocationLocalDataSource {
  const LocationLocalDataSourceImpl();

  static const String _selectedLocationKey = 'selected_location';

  @override
  Future<({double latitude, double longitude})> getCurrentCoordinates() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationAccessException(LocationErrorCodes.serviceDisabled);
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw const LocationAccessException(LocationErrorCodes.permissionDenied);
    }

    final position = await Geolocator.getCurrentPosition();
    return (latitude: position.latitude, longitude: position.longitude);
  }

  @override
  Future<void> saveSelectedLocation(LocationModel location) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_selectedLocationKey, jsonEncode(location.toJson()));
  }

  @override
  Future<LocationModel?> getSavedLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_selectedLocationKey);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return LocationModel.fromJson(decoded);
  }
}
