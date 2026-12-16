/// Domain entity representing an authenticated application user.
class AuthUserEntity {
  const AuthUserEntity({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.governorate = '',
    this.region = '',
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final String governorate;
  final String region;
}
