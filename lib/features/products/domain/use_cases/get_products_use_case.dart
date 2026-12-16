import '../../../../core/errors/result.dart';
import '../entities/product_entity.dart';
import '../repo/products_repo.dart';

/// Retrieves catalog items for [ProductsView].
class GetProductsUseCase {
  const GetProductsUseCase(this._repository);

  final ProductsRepo _repository;

  Future<Result<List<ProductItemEntity>>> call() => _repository.getProducts();
}

/// Retrieves item configuration options for [ProductDetailsView].
class GetProductDetailsUseCase {
  const GetProductDetailsUseCase(this._repository);

  final ProductsRepo _repository;

  Future<Result<ProductDetailsEntity>> call() =>
      _repository.getProductDetails();
}
