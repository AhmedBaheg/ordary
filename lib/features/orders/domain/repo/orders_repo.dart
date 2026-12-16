import '../../../../core/errors/result.dart';
import '../entities/order_entity.dart';

/// Repository contract for retrieving customer orders.
abstract interface class OrdersRepo {
  Future<Result<List<OrderEntity>>> getOrders();
}
