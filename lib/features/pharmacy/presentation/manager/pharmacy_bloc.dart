import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/pharmacy_entity.dart';
import '../../domain/use_cases/get_pharmacy_overview_use_case.dart';
import 'pharmacy_event.dart';
import 'pharmacy_state.dart';

/// Loads Pharmacy overview, medicines, search, filters, and favorite toggles.
class PharmacyBloc extends Bloc<PharmacyEvent, PharmacyState> {
  PharmacyBloc(this._getOverviewUseCase) : super(const PharmacyState()) {
    on<LoadPharmacyOverview>(_onLoad);
    on<UpdatePharmacySearch>(
      (e, emit) => emit(state.copyWith(searchQuery: e.query)),
    );
    on<SelectPharmacyFilter>(
      (e, emit) => emit(state.copyWith(selectedFilterIndex: e.index)),
    );
    on<TogglePharmacyOfferFavorite>(
      (e, emit) => emit(
        state.copyWith(
          offerFavorites: _toggleAt(state.offerFavorites, e.index),
        ),
      ),
    );
    on<TogglePharmacyFavorite>(
      (e, emit) => emit(
        state.copyWith(
          pharmacyFavorites: _toggleAt(state.pharmacyFavorites, e.index),
        ),
      ),
    );
    on<ToggleMedicineFavorite>(
      (e, emit) => emit(
        state.copyWith(
          medicineFavorites: _toggleAt(state.medicineFavorites, e.index),
        ),
      ),
    );
  }

  final GetPharmacyOverviewUseCase _getOverviewUseCase;

  List<bool> _toggleAt(List<bool> list, int index) {
    if (index < 0 || index >= list.length) return list;
    return [
      for (var i = 0; i < list.length; i++) i == index ? !list[i] : list[i],
    ];
  }

  Future<void> _onLoad(
    LoadPharmacyOverview event,
    Emitter<PharmacyState> emit,
  ) async {
    final result = await _getOverviewUseCase();
    if (result is Success<PharmacyOverviewEntity>) {
      emit(
        state.copyWith(
          offers: result.data.offers,
          pharmacies: result.data.pharmacies,
          medicines: result.data.medicines,
          offerFavorites: result.data.offers.map((e) => e.isFavorite).toList(),
          pharmacyFavorites: result.data.pharmacies
              .map((e) => e.isFavorite)
              .toList(),
          medicineFavorites: result.data.medicines
              .map((e) => e.isFavorite)
              .toList(),
        ),
      );
    }
  }
}
