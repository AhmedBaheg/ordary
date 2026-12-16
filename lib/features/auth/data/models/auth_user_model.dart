import '../../domain/entities/auth_user_entity.dart';

/// Data model for [AuthUserEntity] returned by mock local auth data source.
class AuthUserModel extends AuthUserEntity {
  const AuthUserModel({
    required super.id,
    required super.fullName,
    required super.phoneNumber,
    super.governorate,
    super.region,
  });
}
