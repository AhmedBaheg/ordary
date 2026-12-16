import '../../../../core/errors/result.dart';
import '../repo/auth_repo.dart';

/// Updates the user password after OTP verification.
class ResetPasswordUseCase {
  const ResetPasswordUseCase(this._repository);

  final AuthRepo _repository;

  Future<Result<void>> call({required String newPassword}) {
    return _repository.resetPassword(newPassword: newPassword);
  }
}
