import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/use_cases/get_products_use_case.dart';
import 'products_event.dart';
import 'products_state.dart';

/// Manages catalog items, filters, search query, and item details via use cases.
class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc({
    required this._getProductsUseCase,
    required this._getProductDetailsUseCase,
  }) : super(const ProductsState()) {
    on<LoadProducts>(_onLoadProducts);
    on<LoadProductDetails>(_onLoadDetails);
    on<SelectProductsFilter>(
      (e, emit) => emit(state.copyWith(selectedFilterIndex: e.index)),
    );
    on<UpdateProductsSearch>(
      (e, emit) => emit(state.copyWith(searchQuery: e.query)),
    );
  }

  final GetProductsUseCase _getProductsUseCase;
  final GetProductDetailsUseCase _getProductDetailsUseCase;

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await _getProductsUseCase();
    if (result is Success<List<ProductItemEntity>>) {
      emit(state.copyWith(items: result.data, isLoading: false));
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onLoadDetails(
    LoadProductDetails event,
    Emitter<ProductsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await _getProductDetailsUseCase();
    if (result is Success<ProductDetailsEntity>) {
      emit(state.copyWith(details: result.data, isLoading: false));
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }
}
