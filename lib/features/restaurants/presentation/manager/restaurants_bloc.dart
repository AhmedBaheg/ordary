import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/restaurant_entity.dart';
import '../../domain/use_cases/get_restaurants_overview_use_case.dart';
import 'restaurants_event.dart';
import 'restaurants_state.dart';

/// Loads restaurants catalog, featured spots, and meals via use case.
class RestaurantsBloc extends Bloc<RestaurantsEvent, RestaurantsState> {
  RestaurantsBloc(this._getOverviewUseCase) : super(const RestaurantsState()) {
    on<LoadRestaurantsOverview>(_onLoad);
    on<UpdateRestaurantsSearch>(
      (e, emit) => emit(state.copyWith(searchQuery: e.query)),
    );
    on<SelectRestaurantsFilter>(
      (e, emit) => emit(state.copyWith(selectedFilterIndex: e.index)),
    );
  }

  final GetRestaurantsOverviewUseCase _getOverviewUseCase;

  Future<void> _onLoad(
    LoadRestaurantsOverview event,
    Emitter<RestaurantsState> emit,
  ) async {
    final result = await _getOverviewUseCase();
    if (result is Success<RestaurantsOverviewEntity>) {
      emit(
        state.copyWith(
          featured: result.data.featured,
          nearby: result.data.nearby,
          meals: result.data.meals,
        ),
      );
    }
  }
}
