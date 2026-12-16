import '../entities/referral_entity.dart';

/// Contract for loading referral program details.
abstract interface class ReferralRepo {
  Future<ReferralEntity> getReferralInfo();
}
