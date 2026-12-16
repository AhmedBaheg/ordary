import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/selected_location_entity.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/use_cases/get_current_location_use_case.dart';
import '../../domain/use_cases/get_saved_location_use_case.dart';
import '../../domain/use_cases/reverse_geocode_use_case.dart';
import '../../domain/use_cases/save_selected_location_use_case.dart';
import '../../domain/use_cases/search_location_use_case.dart';

part 'location_event.dart';
part 'location_state.dart';

/// BLoC managing location permission, OpenStreetMap geocoding, and selection.
class LocationBloc extends Bloc<LocationEvent, LocationState> {
  LocationBloc({
    required this._getCurrentLocationUseCase,
    required this._reverseGeocodeUseCase,
    required this._searchLocationUseCase,
    required this._saveSelectedLocationUseCase,
    this._getSavedLocationUseCase,
  }) : super(LocationState.initial()) {
    on<LoadSavedLocation>(_onLoadSavedLocation);
    on<RequestCurrentLocation>(_onRequestCurrentLocation);
    on<UpdateMapPosition>(_onUpdateMapPosition);
    on<SearchLocationRequested>(_onSearchLocationRequested);
    on<ConfirmLocationSelection>(_onConfirmLocationSelection);
  }

  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final ReverseGeocodeUseCase _reverseGeocodeUseCase;
  final SearchLocationUseCase _searchLocationUseCase;
  final SaveSelectedLocationUseCase _saveSelectedLocationUseCase;
  final GetSavedLocationUseCase? _getSavedLocationUseCase;

  Future<void> _onLoadSavedLocation(
    LoadSavedLocation event,
    Emitter<LocationState> emit,
  ) async {
    final useCase = _getSavedLocationUseCase;
    if (useCase == null) return;
    final result = await useCase();
    if (result is Success<SelectedLocationEntity?> && result.data != null) {
      emit(state.copyWith(status: LocationStatus.ready, location: result.data));
    }
  }

  Future<void> _onRequestCurrentLocation(
    RequestCurrentLocation event,
    Emitter<LocationState> emit,
  ) async {
    emit(state.copyWith(status: LocationStatus.loading));
    final result = await _getCurrentLocationUseCase(
      languageCode: event.languageCode,
    );

    if (result is Success<SelectedLocationEntity>) {
      emit(state.copyWith(status: LocationStatus.ready, location: result.data));
    } else if (result is Failure<SelectedLocationEntity>) {
      final isDenied =
          result.errorMessage == LocationErrorCodes.permissionDenied ||
          result.errorMessage == LocationErrorCodes.serviceDisabled;
      emit(
        state.copyWith(
          status: isDenied
              ? LocationStatus.permissionDenied
              : LocationStatus.failure,
          errorCode: result.errorMessage,
        ),
      );
    }
  }

  Future<void> _onUpdateMapPosition(
    UpdateMapPosition event,
    Emitter<LocationState> emit,
  ) async {
    final updated = SelectedLocationEntity(
      latitude: event.latitude,
      longitude: event.longitude,
      address: state.location.address,
    );
    emit(state.copyWith(status: LocationStatus.loading, location: updated));

    final result = await _reverseGeocodeUseCase(
      latitude: event.latitude,
      longitude: event.longitude,
      languageCode: event.languageCode,
    );

    if (result is Success<String>) {
      emit(
        state.copyWith(
          status: LocationStatus.ready,
          location: SelectedLocationEntity(
            latitude: event.latitude,
            longitude: event.longitude,
            address: result.data,
          ),
        ),
      );
    } else if (result is Failure<String>) {
      emit(
        state.copyWith(
          status: LocationStatus.failure,
          errorCode: result.errorMessage,
        ),
      );
    }
  }

  Future<void> _onSearchLocationRequested(
    SearchLocationRequested event,
    Emitter<LocationState> emit,
  ) async {
    final query = event.query.trim();
    if (query.isEmpty) return;

    emit(state.copyWith(status: LocationStatus.loading));
    final result = await _searchLocationUseCase(
      query: query,
      languageCode: event.languageCode,
    );

    if (result is Success<SelectedLocationEntity>) {
      emit(state.copyWith(status: LocationStatus.ready, location: result.data));
    } else if (result is Failure<SelectedLocationEntity>) {
      emit(
        state.copyWith(
          status: LocationStatus.failure,
          errorCode: result.errorMessage,
        ),
      );
    }
  }

  Future<void> _onConfirmLocationSelection(
    ConfirmLocationSelection event,
    Emitter<LocationState> emit,
  ) async {
    emit(state.copyWith(status: LocationStatus.saving));
    final result = await _saveSelectedLocationUseCase(state.location);

    if (result is Success<void>) {
      emit(state.copyWith(status: LocationStatus.saved));
    } else if (result is Failure<void>) {
      emit(
        state.copyWith(
          status: LocationStatus.failure,
          errorCode: result.errorMessage,
        ),
      );
    }
  }
}
