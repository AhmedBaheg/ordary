import '../../../../core/errors/result.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repo/products_repo.dart';
import '../data_sources/local/mock_products_local_data_source.dart';

/// Repository implementation loading mock products locally.
class ProductsRepoImpl implements ProductsRepo {
  const ProductsRepoImpl(this._localDataSource);

  final MockProductsLocalDataSource _localDataSource;

  @override
  Future<Result<List<ProductItemEntity>>> getProducts() async {
    return Success(await _localDataSource.getProducts());
  }

  @override
  Future<Result<ProductDetailsEntity>> getProductDetails() async {
    return Success(await _localDataSource.getProductDetails());
  }
}
