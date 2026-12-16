import '../../domain/entities/rewards_entity.dart';

/// Base event for [RewardsBloc].
sealed class RewardsEvent {
  const RewardsEvent();
}

/// Loads initial points, wallet, and coupons mock data.
final class LoadRewardsOverview extends RewardsEvent {
  const LoadRewardsOverview();
}

/// Converts available loyalty points into wallet balance.
final class ConvertPointsRequested extends RewardsEvent {
  const ConvertPointsRequested();
}

/// Filters wallet transaction records by [filter].
final class SelectWalletFilter extends RewardsEvent {
  const SelectWalletFilter(this.filter);

  final WalletFilterType filter;
}

/// Validates and applies the entered promo [code].
final class ApplyCouponRequested extends RewardsEvent {
  const ApplyCouponRequested(this.code);

  final String code;
}

/// Clears transient feedback message after snackbar display.
final class ClearRewardsFeedback extends RewardsEvent {
  const ClearRewardsFeedback();
}
