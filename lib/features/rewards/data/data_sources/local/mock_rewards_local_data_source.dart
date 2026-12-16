import '../../models/rewards_model.dart';

/// Mock local data source supplying points history, wallet, and coupons.
abstract interface class MockRewardsLocalDataSource {
  Future<RewardsOverviewModel> getRewardsOverview();
  Future<int> convertPointsToWallet(int points);
  Future<bool> applyCoupon(String code);
}

class MockRewardsLocalDataSourceImpl implements MockRewardsLocalDataSource {
  const MockRewardsLocalDataSourceImpl();

  static const _validCodes = {'KOTTY20', 'FIRST25'};

  @override
  Future<RewardsOverviewModel> getRewardsOverview() async {
    return const RewardsOverviewModel(
      points: 273,
      pointHistory: [
        PointHistoryModel(
          orderNumber: '101334',
          pointsDelta: 1,
          dateTime: '19 Aug 2026 • 01:34 AM',
        ),
        PointHistoryModel(
          orderNumber: '101325',
          pointsDelta: 89,
          dateTime: '17 Aug 2026 • 11:49 AM',
        ),
        PointHistoryModel(
          orderNumber: '101323',
          pointsDelta: 88,
          dateTime: '17 Aug 2026 • 11:42 AM',
        ),
        PointHistoryModel(
          orderNumber: '101322',
          pointsDelta: 88,
          dateTime: '17 Aug 2026 • 11:33 AM',
        ),
        PointHistoryModel(
          orderNumber: '101282',
          pointsDelta: 0,
          dateTime: '17 Aug 2026 • 10:37 AM',
        ),
      ],
      walletBalance: 0,
      walletTransactions: [],
      coupons: [
        CouponModel(
          id: 'coupon_20',
          code: 'KOTTY20',
          badgeValue: '20%',
          isPercentage: true,
          titleAr: 'خصم 20% على طلبك',
          titleEn: '20% off your order',
          line1Ar: 'الحد الأدنى للطلب 150 ج.م',
          line1En: 'Minimum order 150 EGP',
          line2Ar: 'صالح حتى 30 سبتمبر 2026',
          line2En: 'Valid until 30 Sep 2026',
          highlightPrimary: true,
        ),
        CouponModel(
          id: 'coupon_25',
          code: 'FIRST25',
          badgeValue: '25',
          isPercentage: false,
          titleAr: 'خصم 25 ج.م',
          titleEn: '25 EGP Discount',
          line1Ar: 'على أول طلب من السوبر ماركت',
          line1En: 'On first supermarket order',
          line2Ar: 'صالح للاستخدام مرة واحدة',
          line2En: 'Valid for single use',
          highlightPrimary: false,
        ),
      ],
    );
  }

  @override
  Future<int> convertPointsToWallet(int points) async => points;

  @override
  Future<bool> applyCoupon(String code) async =>
      _validCodes.contains(code.trim().toUpperCase());
}
