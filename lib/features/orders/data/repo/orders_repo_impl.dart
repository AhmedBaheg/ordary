import '../../../../core/errors/result.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repo/orders_repo.dart';
import '../data_sources/local/mock_orders_local_data_source.dart';

/// Repository implementation backed by [MockOrdersLocalDataSource].
class OrdersRepoImpl implements OrdersRepo {
  const OrdersRepoImpl(this._localDataSource);

  final MockOrdersLocalDataSource _localDataSource;

  @override
  Future<Result<List<OrderEntity>>> getOrders() async {
    return Success(await _localDataSource.getOrders());
  }
}
