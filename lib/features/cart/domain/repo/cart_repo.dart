import '../../../../core/errors/result.dart';
import '../entities/cart_entity.dart';

/// Repository contract for Cart overview, checkout item, and order submission.
abstract interface class CartRepo {
  Future<Result<CartOverviewEntity>> getCartOverview();
  Future<Result<void>> submitOrder({required bool isScheduled});
}
