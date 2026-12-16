import '../../domain/entities/selected_location_entity.dart';

/// Data model for serializing OpenStreetMap Nominatim responses and local cache.
class LocationModel extends SelectedLocationEntity {
  const LocationModel({
    required super.latitude,
    required super.longitude,
    required super.address,
  });

  factory LocationModel.fromEntity(SelectedLocationEntity entity) {
    return LocationModel(
      latitude: entity.latitude,
      longitude: entity.longitude,
      address: entity.address,
    );
  }

  factory LocationModel.fromNominatimSearchJson(Map<String, dynamic> json) {
    final lat = double.tryParse('${json['lat']}') ?? 0;
    final lon = double.tryParse('${json['lon']}') ?? 0;
    final address = addressFromNominatimJson(json);
    return LocationModel(latitude: lat, longitude: lon, address: address);
  }

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'latitude': latitude, 'longitude': longitude, 'address': address};
  }

  static String addressFromNominatimJson(Map<String, dynamic> json) {
    final rawAddress = json['address'];
    if (rawAddress is Map<String, dynamic>) {
      final parts = [
        rawAddress['neighbourhood'] ??
            rawAddress['suburb'] ??
            rawAddress['city_district'] ??
            rawAddress['road'],
        rawAddress['city'] ?? rawAddress['town'] ?? rawAddress['state'],
        rawAddress['country'],
      ].whereType<String>().map((e) => e.trim()).where((e) => e.isNotEmpty);
      final joined = parts.toSet().join('، ');
      if (joined.isNotEmpty) return joined;
    }
    return (json['display_name'] as String? ?? '').trim();
  }
}
