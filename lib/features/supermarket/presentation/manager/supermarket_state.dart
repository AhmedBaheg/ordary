import '../../domain/entities/supermarket_entity.dart';

/// Immutable state for [SupermarketBloc].
final class SupermarketState {
  const SupermarketState({
    this.offers = const [],
    this.popular = const [],
    this.storeProducts = const [],
    this.productFavorites = const [],
    this.supermarketSearch = '',
    this.selectedCategoryIndex = -1,
    this.showStoreSearch = false,
    this.storeSearch = '',
    this.selectedStoreFilter = 0,
    this.cartCount = 1,
    this.cartTotal = 96,
  });

  final List<SupermarketProductEntity> offers;
  final List<SupermarketProductEntity> popular;
  final List<StoreProductEntity> storeProducts;
  final List<bool> productFavorites;
  final String supermarketSearch;
  final int selectedCategoryIndex;
  final bool showStoreSearch;
  final String storeSearch;
  final int selectedStoreFilter;
  final int cartCount;
  final int cartTotal;

  List<SupermarketProductEntity> filteredProducts(
    List<SupermarketProductEntity> source,
    String lang,
  ) {
    final query = supermarketSearch.trim().toLowerCase();
    if (query.isEmpty) return source;
    return source
        .where((e) => e.localizedTitle(lang).toLowerCase().contains(query))
        .toList();
  }

  List<({int index, StoreProductEntity item})> filteredStoreProducts(
    String lang,
  ) {
    final query = storeSearch.trim().toLowerCase();
    final indexed = [
      for (var i = 0; i < storeProducts.length; i++)
        (index: i, item: storeProducts[i]),
    ];
    if (query.isEmpty) return indexed;
    return indexed
        .where((e) => e.item.localizedTitle(lang).toLowerCase().contains(query))
        .toList();
  }

  SupermarketState copyWith({
    List<SupermarketProductEntity>? offers,
    List<SupermarketProductEntity>? popular,
    List<StoreProductEntity>? storeProducts,
    List<bool>? productFavorites,
    String? supermarketSearch,
    int? selectedCategoryIndex,
    bool? showStoreSearch,
    String? storeSearch,
    int? selectedStoreFilter,
    int? cartCount,
    int? cartTotal,
  }) {
    return SupermarketState(
      offers: offers ?? this.offers,
      popular: popular ?? this.popular,
      storeProducts: storeProducts ?? this.storeProducts,
      productFavorites: productFavorites ?? this.productFavorites,
      supermarketSearch: supermarketSearch ?? this.supermarketSearch,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
      showStoreSearch: showStoreSearch ?? this.showStoreSearch,
      storeSearch: storeSearch ?? this.storeSearch,
      selectedStoreFilter: selectedStoreFilter ?? this.selectedStoreFilter,
      cartCount: cartCount ?? this.cartCount,
      cartTotal: cartTotal ?? this.cartTotal,
    );
  }
}
