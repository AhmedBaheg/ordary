/// Base event for [SupermarketBloc].
sealed class SupermarketEvent {
  const SupermarketEvent();
}

final class LoadSupermarketOverview extends SupermarketEvent {
  const LoadSupermarketOverview();
}

final class UpdateSupermarketSearch extends SupermarketEvent {
  const UpdateSupermarketSearch(this.query);

  final String query;
}

final class SelectSupermarketCategory extends SupermarketEvent {
  const SelectSupermarketCategory(this.index);

  final int index;
}

final class ToggleStoreSearch extends SupermarketEvent {
  const ToggleStoreSearch();
}

final class UpdateStoreSearch extends SupermarketEvent {
  const UpdateStoreSearch(this.query);

  final String query;
}

final class SelectStoreFilter extends SupermarketEvent {
  const SelectStoreFilter(this.index);

  final int index;
}

final class ToggleStoreProductFavorite extends SupermarketEvent {
  const ToggleStoreProductFavorite(this.index);

  final int index;
}

final class AddStoreProductToCart extends SupermarketEvent {
  const AddStoreProductToCart(this.unitPrice);

  final int unitPrice;
}
