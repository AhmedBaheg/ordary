import '../../../../core/errors/result.dart';
import '../entities/supermarket_entity.dart';

/// Repository contract for Supermarket products and store catalog.
abstract interface class SupermarketRepo {
  Future<Result<SupermarketOverviewEntity>> getSupermarketOverview();
}
