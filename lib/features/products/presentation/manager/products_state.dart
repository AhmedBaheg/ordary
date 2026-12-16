import '../../domain/entities/product_entity.dart';

/// Immutable state for [ProductsBloc].
final class ProductsState {
  const ProductsState({
    this.items = const [],
    this.details,
    this.selectedFilterIndex = 0,
    this.searchQuery = '',
    this.isLoading = false,
  });

  final List<ProductItemEntity> items;
  final ProductDetailsEntity? details;
  final int selectedFilterIndex;
  final String searchQuery;
  final bool isLoading;

  List<ProductItemEntity> filteredItems(String languageCode) {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return items;
    return items.where((item) {
      return item.localizedTitle(languageCode).toLowerCase().contains(query) ||
          item.localizedSubtitle(languageCode).toLowerCase().contains(query);
    }).toList();
  }

  ProductsState copyWith({
    List<ProductItemEntity>? items,
    ProductDetailsEntity? details,
    int? selectedFilterIndex,
    String? searchQuery,
    bool? isLoading,
  }) {
    return ProductsState(
      items: items ?? this.items,
      details: details ?? this.details,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
