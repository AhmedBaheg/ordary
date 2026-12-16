import '../../../../core/errors/result.dart';
import '../../domain/entities/rewards_entity.dart';
import '../../domain/repo/rewards_repo.dart';
import '../data_sources/local/mock_rewards_local_data_source.dart';

/// Repository implementation backed by [MockRewardsLocalDataSource].
class RewardsRepoImpl implements RewardsRepo {
  const RewardsRepoImpl(this._localDataSource);

  final MockRewardsLocalDataSource _localDataSource;

  @override
  Future<Result<RewardsOverviewEntity>> getRewardsOverview() async {
    return Success(await _localDataSource.getRewardsOverview());
  }

  @override
  Future<Result<int>> convertPointsToWallet(int points) async {
    return Success(await _localDataSource.convertPointsToWallet(points));
  }

  @override
  Future<Result<bool>> applyCoupon(String code) async {
    return Success(await _localDataSource.applyCoupon(code));
  }
}
