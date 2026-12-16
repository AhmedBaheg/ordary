import '../../domain/entities/referral_entity.dart';
import '../../domain/repo/referral_repo.dart';
import '../data_sources/local/mock_referral_local_data_source.dart';

/// Repository bridging [MockReferralLocalDataSource] to domain [ReferralRepo].
class ReferralRepoImpl implements ReferralRepo {
  const ReferralRepoImpl(this._localDataSource);

  final MockReferralLocalDataSource _localDataSource;

  @override
  Future<ReferralEntity> getReferralInfo() =>
      _localDataSource.getReferralInfo();
}
