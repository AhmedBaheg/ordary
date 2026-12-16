import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../domain/repositories/location_repository.dart';
import '../../models/location_model.dart';

/// Remote data source querying OpenStreetMap Nominatim for geocoding and search.
abstract interface class LocationRemoteDataSource {
  Future<String> reverseGeocode({
    required double latitude,
    required double longitude,
    required String languageCode,
  });

  Future<LocationModel> searchLocation({
    required String query,
    required String languageCode,
  });
}

/// HTTP-backed implementation querying OpenStreetMap Nominatim API.
class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  LocationRemoteDataSourceImpl({http.Client? client})
    : _client = client ?? http.Client();

  static const _host = 'nominatim.openstreetmap.org';
  static const _headers = {'User-Agent': 'OrdaryApp/1.0 (Flutter)'};

  final http.Client _client;

  @override
  Future<String> reverseGeocode({
    required double latitude,
    required double longitude,
    required String languageCode,
  }) async {
    final uri = Uri.https(_host, '/reverse', {
      'format': 'jsonv2',
      'lat': '$latitude',
      'lon': '$longitude',
      'accept-language': languageCode,
    });
    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw Exception(LocationErrorCodes.lookupFailed);
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return LocationModel.addressFromNominatimJson(data);
  }

  @override
  Future<LocationModel> searchLocation({
    required String query,
    required String languageCode,
  }) async {
    final uri = Uri.https(_host, '/search', {
      'format': 'jsonv2',
      'q': query,
      'limit': '1',
      'addressdetails': '1',
      'accept-language': languageCode,
    });
    final response = await _client.get(uri, headers: _headers);
    if (response.statusCode != 200) {
      throw Exception(LocationErrorCodes.lookupFailed);
    }
    final list = jsonDecode(response.body) as List<dynamic>;
    if (list.isEmpty) {
      throw Exception(LocationErrorCodes.lookupFailed);
    }
    return LocationModel.fromNominatimSearchJson(
      list.first as Map<String, dynamic>,
    );
  }
}
