import '../../../../core/errors/result.dart';
import '../entities/rewards_entity.dart';

/// Repository contract for points, wallet balance/history, and coupons.
abstract interface class RewardsRepo {
  Future<Result<RewardsOverviewEntity>> getRewardsOverview();
  Future<Result<int>> convertPointsToWallet(int points);
  Future<Result<bool>> applyCoupon(String code);
}
