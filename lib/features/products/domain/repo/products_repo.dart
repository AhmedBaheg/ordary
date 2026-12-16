import '../../../../core/errors/result.dart';
import '../entities/product_entity.dart';

/// Repository contract for catalog products and product details.
abstract interface class ProductsRepo {
  Future<Result<List<ProductItemEntity>>> getProducts();
  Future<Result<ProductDetailsEntity>> getProductDetails();
}
