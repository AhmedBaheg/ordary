import '../../../../core/errors/result.dart';
import '../../domain/entities/auth_user_entity.dart';
import '../../domain/repo/auth_repo.dart';
import '../data_sources/local/mock_auth_local_data_source.dart';

/// Repository implementation delegating auth flows to [MockAuthLocalDataSource].
class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl(this._localDataSource);

  final MockAuthLocalDataSource _localDataSource;

  @override
  Future<Result<AuthUserEntity>> login({
    required String phoneNumber,
    required String password,
  }) async {
    final user = await _localDataSource.login(
      phoneNumber: phoneNumber,
      password: password,
    );
    return Success(user);
  }

  @override
  Future<Result<AuthUserEntity>> createAccount({
    required String fullName,
    required String phoneNumber,
    required String governorate,
    required String region,
    required String password,
  }) async {
    final user = await _localDataSource.createAccount(
      fullName: fullName,
      phoneNumber: phoneNumber,
      governorate: governorate,
      region: region,
    );
    return Success(user);
  }

  @override
  Future<Result<void>> verifyOtp({required String otp}) async {
    await _localDataSource.verifyOtp(otp: otp);
    return const Success(null);
  }

  @override
  Future<Result<void>> resetPassword({required String newPassword}) async {
    await _localDataSource.resetPassword(newPassword: newPassword);
    return const Success(null);
  }
}
