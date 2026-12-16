import '../../../../core/errors/result.dart';
import '../entities/profile_entity.dart';

/// Repository contract for profile overview, preference updates, & account ops.
abstract interface class ProfileRepo {
  Future<Result<ProfileEntity>> getProfile();
  Future<Result<void>> updateDarkMode(bool enabled);
  Future<Result<void>> updateNotifications(bool enabled);
  Future<Result<void>> logout();
  Future<Result<void>> deleteAccount();
}
