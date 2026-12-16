import '../entities/referral_entity.dart';
import '../repo/referral_repo.dart';

/// Retrieves user referral code and per-invite reward amount.
class GetReferralInfoUseCase {
  const GetReferralInfoUseCase(this._repo);

  final ReferralRepo _repo;

  Future<ReferralEntity> call() => _repo.getReferralInfo();
}
