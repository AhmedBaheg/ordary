/// Core domain entity holding user profile, balances, & preference flags.
class ProfileEntity {
  const ProfileEntity({
    required this.titleAr,
    required this.titleEn,
    required this.fullNameAr,
    required this.fullNameEn,
    required this.tierLabelAr,
    required this.tierLabelEn,
    required this.points,
    required this.walletBalance,
    this.isDarkMode = false,
    this.isNotificationsEnabled = true,
  });

  final String titleAr;
  final String titleEn;
  final String fullNameAr;
  final String fullNameEn;
  final String tierLabelAr;
  final String tierLabelEn;
  final int points;
  final int walletBalance;
  final bool isDarkMode;
  final bool isNotificationsEnabled;

  String localizedTitle(String languageCode) =>
      languageCode == 'ar' ? titleAr : titleEn;

  String localizedFullName(String languageCode) =>
      languageCode == 'ar' ? fullNameAr : fullNameEn;

  String localizedTier(String languageCode) =>
      languageCode == 'ar' ? tierLabelAr : tierLabelEn;

  ProfileEntity copyWith({bool? isDarkMode, bool? isNotificationsEnabled}) {
    return ProfileEntity(
      titleAr: titleAr,
      titleEn: titleEn,
      fullNameAr: fullNameAr,
      fullNameEn: fullNameEn,
      tierLabelAr: tierLabelAr,
      tierLabelEn: tierLabelEn,
      points: points,
      walletBalance: walletBalance,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isNotificationsEnabled:
          isNotificationsEnabled ?? this.isNotificationsEnabled,
    );
  }
}
