import '../../../../core/errors/result.dart';
import '../entities/rewards_entity.dart';
import '../repo/rewards_repo.dart';

/// Loads initial points, wallet, and coupon data.
class GetRewardsOverviewUseCase {
  const GetRewardsOverviewUseCase(this._repo);

  final RewardsRepo _repo;

  Future<Result<RewardsOverviewEntity>> call() => _repo.getRewardsOverview();
}

/// Converts convertible loyalty points into wallet balance.
class ConvertPointsUseCase {
  const ConvertPointsUseCase(this._repo);

  final RewardsRepo _repo;

  Future<Result<int>> call(int points) => _repo.convertPointsToWallet(points);
}

/// Validates and applies a discount promo code.
class ApplyRewardCouponUseCase {
  const ApplyRewardCouponUseCase(this._repo);

  final RewardsRepo _repo;

  Future<Result<bool>> call(String code) => _repo.applyCoupon(code);
}
