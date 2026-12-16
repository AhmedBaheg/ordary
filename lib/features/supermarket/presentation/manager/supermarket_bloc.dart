import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/supermarket_entity.dart';
import '../../domain/use_cases/get_supermarket_overview_use_case.dart';
import 'supermarket_event.dart';
import 'supermarket_state.dart';

/// Manages Supermarket overview, Metro store catalog, filters, and cart count.
class SupermarketBloc extends Bloc<SupermarketEvent, SupermarketState> {
  SupermarketBloc(this._getOverviewUseCase) : super(const SupermarketState()) {
    on<LoadSupermarketOverview>(_onLoad);
    on<UpdateSupermarketSearch>(
      (e, emit) => emit(state.copyWith(supermarketSearch: e.query)),
    );
    on<SelectSupermarketCategory>(
      (e, emit) => emit(state.copyWith(selectedCategoryIndex: e.index)),
    );
    on<ToggleStoreSearch>(
      (e, emit) =>
          emit(state.copyWith(showStoreSearch: !state.showStoreSearch)),
    );
    on<UpdateStoreSearch>(
      (e, emit) => emit(state.copyWith(storeSearch: e.query)),
    );
    on<SelectStoreFilter>(
      (e, emit) => emit(state.copyWith(selectedStoreFilter: e.index)),
    );
    on<ToggleStoreProductFavorite>(_onToggleFavorite);
    on<AddStoreProductToCart>(
      (e, emit) => emit(
        state.copyWith(
          cartCount: state.cartCount + 1,
          cartTotal: state.cartTotal + e.unitPrice,
        ),
      ),
    );
  }

  final GetSupermarketOverviewUseCase _getOverviewUseCase;

  Future<void> _onLoad(
    LoadSupermarketOverview event,
    Emitter<SupermarketState> emit,
  ) async {
    final result = await _getOverviewUseCase();
    if (result is Success<SupermarketOverviewEntity>) {
      emit(
        state.copyWith(
          offers: result.data.offers,
          popular: result.data.popular,
          storeProducts: result.data.storeProducts,
          productFavorites: result.data.storeProducts
              .map((e) => e.isFavorite)
              .toList(),
        ),
      );
    }
  }

  void _onToggleFavorite(
    ToggleStoreProductFavorite event,
    Emitter<SupermarketState> emit,
  ) {
    final favs = [
      for (var i = 0; i < state.productFavorites.length; i++)
        i == event.index
            ? !state.productFavorites[i]
            : state.productFavorites[i],
    ];
    emit(state.copyWith(productFavorites: favs));
  }
}
