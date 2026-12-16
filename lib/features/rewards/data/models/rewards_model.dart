import '../../domain/entities/rewards_entity.dart';

class PointHistoryModel extends PointHistoryEntity {
  const PointHistoryModel({
    required super.orderNumber,
    required super.pointsDelta,
    required super.dateTime,
    super.isCredit,
  });
}

class CouponModel extends CouponEntity {
  const CouponModel({
    required super.id,
    required super.code,
    required super.badgeValue,
    required super.isPercentage,
    required super.titleAr,
    required super.titleEn,
    required super.line1Ar,
    required super.line1En,
    required super.line2Ar,
    required super.line2En,
    required super.highlightPrimary,
  });
}

class RewardsOverviewModel extends RewardsOverviewEntity {
  const RewardsOverviewModel({
    required super.points,
    required super.pointHistory,
    required super.walletBalance,
    required super.walletTransactions,
    required super.coupons,
  });
}
