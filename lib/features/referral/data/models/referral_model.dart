import '../../domain/entities/referral_entity.dart';

/// DTO model mapping referral JSON data to [ReferralEntity].
class ReferralModel extends ReferralEntity {
  const ReferralModel({
    required super.referralCode,
    required super.rewardAmount,
  });
}
