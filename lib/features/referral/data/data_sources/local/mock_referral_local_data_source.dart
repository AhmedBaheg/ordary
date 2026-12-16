import '../../models/referral_model.dart';

/// Mock local data source providing referral data matching design JSON.
abstract interface class MockReferralLocalDataSource {
  Future<ReferralModel> getReferralInfo();
}

/// Default mock implementation for KOTTY referral screen.
class MockReferralLocalDataSourceImpl implements MockReferralLocalDataSource {
  const MockReferralLocalDataSourceImpl();

  @override
  Future<ReferralModel> getReferralInfo() async {
    return const ReferralModel(referralCode: 'IIDAC3BJY3', rewardAmount: 5);
  }
}
