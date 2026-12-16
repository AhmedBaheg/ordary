import '../../../../core/errors/result.dart';
import '../repo/auth_repo.dart';

/// Verifies a 4-digit OTP code during registration or password recovery.
class VerifyOtpUseCase {
  const VerifyOtpUseCase(this._repository);

  final AuthRepo _repository;

  Future<Result<void>> call({required String otp}) {
    return _repository.verifyOtp(otp: otp);
  }
}
