import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/home_overview_entity.dart';
import '../../domain/use_cases/get_home_overview_use_case.dart';
import 'home_event.dart';
import 'home_state.dart';

/// Loads featured stores and special offers for Home via [GetHomeOverviewUseCase].
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getHomeOverviewUseCase) : super(const HomeInitial()) {
    on<LoadHomeOverview>(_onLoadHomeOverview);
  }

  final GetHomeOverviewUseCase _getHomeOverviewUseCase;

  Future<void> _onLoadHomeOverview(
    LoadHomeOverview event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    final result = await _getHomeOverviewUseCase();
    if (result is Success<HomeOverviewEntity>) {
      emit(HomeLoaded(overview: result.data));
    } else if (result is Failure<HomeOverviewEntity>) {
      emit(HomeError(message: result.errorMessage));
    }
  }
}
