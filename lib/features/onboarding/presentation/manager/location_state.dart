part of 'location_bloc.dart';

enum LocationStatus {
  initial,
  loading,
  ready,
  permissionDenied,
  saving,
  saved,
  failure,
}

@immutable
final class LocationState {
  const LocationState({
    required this.status,
    required this.location,
    this.errorCode,
  });

  factory LocationState.initial() {
    return const LocationState(
      status: LocationStatus.initial,
      location: SelectedLocationEntity(
        latitude: SelectedLocationEntity.defaultLatitude,
        longitude: SelectedLocationEntity.defaultLongitude,
        address: '',
      ),
    );
  }

  final LocationStatus status;
  final SelectedLocationEntity location;
  final String? errorCode;

  LocationState copyWith({
    LocationStatus? status,
    SelectedLocationEntity? location,
    String? errorCode,
  }) {
    return LocationState(
      status: status ?? this.status,
      location: location ?? this.location,
      errorCode: errorCode,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LocationState &&
        other.status == status &&
        other.location == location &&
        other.errorCode == errorCode;
  }

  @override
  int get hashCode => Object.hash(status, location, errorCode);
}
