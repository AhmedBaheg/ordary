import '../../../../core/errors/result.dart';
import '../entities/order_entity.dart';
import '../repo/orders_repo.dart';

/// Use case retrieving the list of customer orders across all statuses.
class GetOrdersUseCase {
  const GetOrdersUseCase(this._repo);

  final OrdersRepo _repo;

  Future<Result<List<OrderEntity>>> call() => _repo.getOrders();
}
