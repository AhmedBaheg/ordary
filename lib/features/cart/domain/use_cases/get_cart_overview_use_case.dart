import '../../../../core/errors/result.dart';
import '../entities/cart_entity.dart';
import '../repo/cart_repo.dart';

/// Retrieves mock Cart items, checkout summary item, and payment fees.
class GetCartOverviewUseCase {
  const GetCartOverviewUseCase(this._repository);

  final CartRepo _repository;

  Future<Result<CartOverviewEntity>> call() => _repository.getCartOverview();
}

/// Submits or schedules an order via [CartRepo].
class SubmitOrderUseCase {
  const SubmitOrderUseCase(this._repository);

  final CartRepo _repository;

  Future<Result<void>> call({required bool isScheduled}) {
    return _repository.submitOrder(isScheduled: isScheduled);
  }
}
