import '../../domain/entities/profile_entity.dart';

/// Data model mapping local/mock profile records to [ProfileEntity].
class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.titleAr,
    required super.titleEn,
    required super.fullNameAr,
    required super.fullNameEn,
    required super.tierLabelAr,
    required super.tierLabelEn,
    required super.points,
    required super.walletBalance,
    super.isDarkMode,
    super.isNotificationsEnabled,
  });
}
