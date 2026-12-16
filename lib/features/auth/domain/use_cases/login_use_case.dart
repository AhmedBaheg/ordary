import '../../../../core/errors/result.dart';
import '../entities/auth_user_entity.dart';
import '../repo/auth_repo.dart';

/// Authenticates a user using phone number and password.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepo _repository;

  Future<Result<AuthUserEntity>> call({
    required String phoneNumber,
    required String password,
  }) {
    return _repository.login(phoneNumber: phoneNumber, password: password);
  }
}
