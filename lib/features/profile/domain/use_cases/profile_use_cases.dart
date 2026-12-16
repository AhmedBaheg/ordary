import '../../../../core/errors/result.dart';
import '../entities/profile_entity.dart';
import '../repo/profile_repo.dart';

/// Loads user profile details and current preference toggles.
class GetProfileUseCase {
  const GetProfileUseCase(this._repo);

  final ProfileRepo _repo;

  Future<Result<ProfileEntity>> call() => _repo.getProfile();
}

/// Persists preference toggles (dark mode / notifications) via [ProfileRepo].
class UpdateProfilePreferencesUseCase {
  const UpdateProfilePreferencesUseCase(this._repo);

  final ProfileRepo _repo;

  Future<Result<void>> setDarkMode(bool enabled) =>
      _repo.updateDarkMode(enabled);

  Future<Result<void>> setNotifications(bool enabled) =>
      _repo.updateNotifications(enabled);
}

/// Executes user logout and permanent account deletion actions.
class ProfileAccountActionsUseCase {
  const ProfileAccountActionsUseCase(this._repo);

  final ProfileRepo _repo;

  Future<Result<void>> logout() => _repo.logout();

  Future<Result<void>> deleteAccount() => _repo.deleteAccount();
}
