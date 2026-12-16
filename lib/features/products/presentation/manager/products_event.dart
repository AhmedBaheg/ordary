/// Base event for [ProductsBloc].
sealed class ProductsEvent {
  const ProductsEvent();
}

final class LoadProducts extends ProductsEvent {
  const LoadProducts();
}

final class LoadProductDetails extends ProductsEvent {
  const LoadProductDetails();
}

final class SelectProductsFilter extends ProductsEvent {
  const SelectProductsFilter(this.index);

  final int index;
}

final class UpdateProductsSearch extends ProductsEvent {
  const UpdateProductsSearch(this.query);

  final String query;
}
