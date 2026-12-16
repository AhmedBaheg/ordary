import '../../domain/entities/rewards_entity.dart';

/// One-shot UI feedback events emitted by [RewardsBloc].
enum RewardsFeedback {
  none,
  pointsConverted,
  pointsEmpty,
  couponApplied,
  couponInvalid,
}

/// Immutable state managing points, wallet balance/history, and coupons.
class RewardsState {
  const RewardsState({
    this.points = 0,
    this.pointHistory = const [],
    this.walletBalance = 0,
    this.walletTransactions = const [],
    this.walletFilter = WalletFilterType.all,
    this.coupons = const [],
    this.appliedCouponCode,
    this.feedback = RewardsFeedback.none,
  });

  final int points;
  final List<PointHistoryEntity> pointHistory;
  final int walletBalance;
  final List<WalletTransactionEntity> walletTransactions;
  final WalletFilterType walletFilter;
  final List<CouponEntity> coupons;
  final String? appliedCouponCode;
  final RewardsFeedback feedback;

  List<WalletTransactionEntity> get filteredTransactions {
    return switch (walletFilter) {
      WalletFilterType.all => walletTransactions,
      WalletFilterType.credit =>
        walletTransactions.where((t) => t.isCredit).toList(),
      WalletFilterType.debit =>
        walletTransactions.where((t) => !t.isCredit).toList(),
    };
  }

  RewardsState copyWith({
    int? points,
    List<PointHistoryEntity>? pointHistory,
    int? walletBalance,
    List<WalletTransactionEntity>? walletTransactions,
    WalletFilterType? walletFilter,
    List<CouponEntity>? coupons,
    String? appliedCouponCode,
    RewardsFeedback? feedback,
  }) {
    return RewardsState(
      points: points ?? this.points,
      pointHistory: pointHistory ?? this.pointHistory,
      walletBalance: walletBalance ?? this.walletBalance,
      walletTransactions: walletTransactions ?? this.walletTransactions,
      walletFilter: walletFilter ?? this.walletFilter,
      coupons: coupons ?? this.coupons,
      appliedCouponCode: appliedCouponCode ?? this.appliedCouponCode,
      feedback: feedback ?? this.feedback,
    );
  }
}
