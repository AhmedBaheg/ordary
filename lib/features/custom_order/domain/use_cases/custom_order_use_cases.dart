import '../../../../core/errors/result.dart';
import '../entities/custom_order_entity.dart';
import '../repo/custom_order_repo.dart';

/// Loads prefilled sender defaults for the Custom Order screen.
class GetCustomOrderDefaultsUseCase {
  const GetCustomOrderDefaultsUseCase(this._repo);

  final CustomOrderRepo _repo;

  Future<Result<CustomOrderDefaultsEntity>> call() => _repo.getSenderDefaults();
}

/// Submits a validated custom order request.
class SubmitCustomOrderUseCase {
  const SubmitCustomOrderUseCase(this._repo);

  final CustomOrderRepo _repo;

  Future<Result<void>> call(CustomOrderSubmissionEntity submission) =>
      _repo.submitCustomOrder(submission);
}
