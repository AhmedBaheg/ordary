part of 'location_bloc.dart';

@immutable
sealed class LocationEvent {
  const LocationEvent();
}

final class RequestCurrentLocation extends LocationEvent {
  const RequestCurrentLocation({required this.languageCode});

  final String languageCode;
}

final class UpdateMapPosition extends LocationEvent {
  const UpdateMapPosition({
    required this.latitude,
    required this.longitude,
    required this.languageCode,
  });

  final double latitude;
  final double longitude;
  final String languageCode;
}

final class SearchLocationRequested extends LocationEvent {
  const SearchLocationRequested({
    required this.query,
    required this.languageCode,
  });

  final String query;
  final String languageCode;
}

final class ConfirmLocationSelection extends LocationEvent {
  const ConfirmLocationSelection();
}

final class LoadSavedLocation extends LocationEvent {
  const LoadSavedLocation();
}
