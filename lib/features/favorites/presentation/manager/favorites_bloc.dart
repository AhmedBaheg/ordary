import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/favorite_entity.dart';
import '../../domain/use_cases/get_favorites_use_case.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

/// Manages favorite products/stores loading, tab switching, and unfavoriting.
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc({required this._getFavoritesUseCase})
    : super(const FavoritesState()) {
    on<LoadFavorites>(_onLoad);
    on<SelectFavoritesTab>(
      (e, emit) => emit(state.copyWith(selectedTab: e.tab)),
    );
    on<RemoveFavoriteItem>(
      (e, emit) => emit(
        state.copyWith(
          items: state.items.where((item) => item.id != e.id).toList(),
        ),
      ),
    );
    on<SetFavoritesAuthOverride>(
      (e, emit) => emit(
        state.copyWith(
          authOverride: e.isAuthenticated,
          clearAuthOverride: e.isAuthenticated == null,
        ),
      ),
    );
  }

  final GetFavoritesUseCase _getFavoritesUseCase;

  Future<void> _onLoad(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    final result = await _getFavoritesUseCase();
    if (result is Success<List<FavoriteItemEntity>>) {
      emit(state.copyWith(items: result.data, isLoaded: true));
    }
  }
}
