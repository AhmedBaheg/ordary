import '../../../../core/errors/result.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repo/profile_repo.dart';
import '../data_sources/local/mock_profile_local_data_source.dart';

/// Repository implementation backed by [MockProfileLocalDataSource].
class ProfileRepoImpl implements ProfileRepo {
  const ProfileRepoImpl(this._localDataSource);

  final MockProfileLocalDataSource _localDataSource;

  @override
  Future<Result<ProfileEntity>> getProfile() async {
    return Success(await _localDataSource.getProfile());
  }

  @override
  Future<Result<void>> updateDarkMode(bool enabled) async {
    await _localDataSource.updateDarkMode(enabled);
    return const Success(null);
  }

  @override
  Future<Result<void>> updateNotifications(bool enabled) async {
    await _localDataSource.updateNotifications(enabled);
    return const Success(null);
  }

  @override
  Future<Result<void>> logout() async {
    await _localDataSource.logout();
    return const Success(null);
  }

  @override
  Future<Result<void>> deleteAccount() async {
    await _localDataSource.deleteAccount();
    return const Success(null);
  }
}
