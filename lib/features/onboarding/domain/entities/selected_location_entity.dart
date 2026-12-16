/// Represents a geographic coordinate and resolved human-readable address.
class SelectedLocationEntity {
  const SelectedLocationEntity({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  static const double defaultLatitude = 30.0444;
  static const double defaultLongitude = 31.2357;

  final double latitude;
  final double longitude;
  final String address;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SelectedLocationEntity &&
        other.latitude == latitude &&
        other.longitude == longitude &&
        other.address == address;
  }

  @override
  int get hashCode => Object.hash(latitude, longitude, address);
}
