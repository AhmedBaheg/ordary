import '../../../../core/errors/result.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/repo/cart_repo.dart';
import '../data_sources/local/mock_cart_local_data_source.dart';

/// Repository implementation loading mock cart and checkout data locally.
class CartRepoImpl implements CartRepo {
  const CartRepoImpl(this._localDataSource);

  final MockCartLocalDataSource _localDataSource;

  @override
  Future<Result<CartOverviewEntity>> getCartOverview() async {
    return Success(
      CartOverviewEntity(
        cartItems: await _localDataSource.getCartItems(),
        checkoutItem: await _localDataSource.getCheckoutItem(),
        payment: await _localDataSource.getPaymentBreakdown(),
      ),
    );
  }

  @override
  Future<Result<void>> submitOrder({required bool isScheduled}) async {
    await _localDataSource.submitOrder(isScheduled: isScheduled);
    return const Success(null);
  }
}
