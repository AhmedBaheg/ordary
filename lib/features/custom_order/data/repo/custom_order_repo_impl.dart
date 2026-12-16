import '../../../../core/errors/result.dart';
import '../../domain/entities/custom_order_entity.dart';
import '../../domain/repo/custom_order_repo.dart';
import '../data_sources/local/mock_custom_order_local_data_source.dart';

/// Repository implementation backed by [MockCustomOrderLocalDataSource].
class CustomOrderRepoImpl implements CustomOrderRepo {
  const CustomOrderRepoImpl(this._localDataSource);

  final MockCustomOrderLocalDataSource _localDataSource;

  @override
  Future<Result<CustomOrderDefaultsEntity>> getSenderDefaults() async {
    return Success(await _localDataSource.getSenderDefaults());
  }

  @override
  Future<Result<void>> submitCustomOrder(
    CustomOrderSubmissionEntity submission,
  ) async {
    await _localDataSource.submitCustomOrder(submission);
    return const Success(null);
  }
}
