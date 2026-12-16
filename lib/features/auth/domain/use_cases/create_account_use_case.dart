import '../../../../core/errors/result.dart';
import '../entities/auth_user_entity.dart';
import '../repo/auth_repo.dart';

/// Registers a new user account via [AuthRepo].
class CreateAccountUseCase {
  const CreateAccountUseCase(this._repository);

  final AuthRepo _repository;

  Future<Result<AuthUserEntity>> call({
    required String fullName,
    required String phoneNumber,
    required String governorate,
    required String region,
    required String password,
  }) {
    return _repository.createAccount(
      fullName: fullName,
      phoneNumber: phoneNumber,
      governorate: governorate,
      region: region,
      password: password,
    );
  }
}
