/// Filter modes available on the Wallet transaction history view.
enum WalletFilterType { all, credit, debit }

/// Single earned or redeemed point history record.
class PointHistoryEntity {
  const PointHistoryEntity({
    required this.orderNumber,
    required this.pointsDelta,
    required this.dateTime,
    this.isCredit = true,
  });

  final String orderNumber;
  final int pointsDelta;
  final String dateTime;
  final bool isCredit;
}

/// Single wallet balance movement record.
class WalletTransactionEntity {
  const WalletTransactionEntity({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.amount,
    required this.dateTime,
    this.isCredit = true,
  });

  final String id;
  final String titleAr;
  final String titleEn;
  final int amount;
  final String dateTime;
  final bool isCredit;

  String localizedTitle(String languageCode) =>
      languageCode == 'ar' ? titleAr : titleEn;
}

/// Discount coupon entity shown on CouponsView.
class CouponEntity {
  const CouponEntity({
    required this.id,
    required this.code,
    required this.badgeValue,
    required this.isPercentage,
    required this.titleAr,
    required this.titleEn,
    required this.line1Ar,
    required this.line1En,
    required this.line2Ar,
    required this.line2En,
    required this.highlightPrimary,
  });

  final String id;
  final String code;
  final String badgeValue;
  final bool isPercentage;
  final String titleAr;
  final String titleEn;
  final String line1Ar;
  final String line1En;
  final String line2Ar;
  final String line2En;
  final bool highlightPrimary;

  String localizedTitle(String lang) => lang == 'ar' ? titleAr : titleEn;
  String localizedLine1(String lang) => lang == 'ar' ? line1Ar : line1En;
  String localizedLine2(String lang) => lang == 'ar' ? line2Ar : line2En;
}

/// Aggregate snapshot loaded by [GetRewardsOverviewUseCase].
class RewardsOverviewEntity {
  const RewardsOverviewEntity({
    required this.points,
    required this.pointHistory,
    required this.walletBalance,
    required this.walletTransactions,
    required this.coupons,
  });

  final int points;
  final List<PointHistoryEntity> pointHistory;
  final int walletBalance;
  final List<WalletTransactionEntity> walletTransactions;
  final List<CouponEntity> coupons;
}
