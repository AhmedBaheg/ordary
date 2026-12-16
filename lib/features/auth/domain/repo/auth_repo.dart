import '../../../../core/errors/result.dart';
import '../entities/auth_user_entity.dart';

/// Repository contract for authentication and password recovery flows.
abstract interface class AuthRepo {
  Future<Result<AuthUserEntity>> login({
    required String phoneNumber,
    required String password,
  });

  Future<Result<AuthUserEntity>> createAccount({
    required String fullName,
    required String phoneNumber,
    required String governorate,
    required String region,
    required String password,
  });

  Future<Result<void>> verifyOtp({required String otp});

  Future<Result<void>> resetPassword({required String newPassword});
}
