import '../../models/profile_model.dart';

/// Mock local data source supplying profile data and simulating settings ops.
abstract interface class MockProfileLocalDataSource {
  Future<ProfileModel> getProfile();
  Future<void> updateDarkMode(bool enabled);
  Future<void> updateNotifications(bool enabled);
  Future<void> logout();
  Future<void> deleteAccount();
}

class MockProfileLocalDataSourceImpl implements MockProfileLocalDataSource {
  const MockProfileLocalDataSourceImpl();

  @override
  Future<ProfileModel> getProfile() async {
    return const ProfileModel(
      titleAr: 'مستخدم',
      titleEn: 'User',
      fullNameAr: 'عمر محمد',
      fullNameEn: 'Omar Mohamed',
      tierLabelAr: 'عميل مميز',
      tierLabelEn: 'VIP Customer',
      points: 0,
      walletBalance: 54,
      isDarkMode: false,
      isNotificationsEnabled: true,
    );
  }

  @override
  Future<void> updateDarkMode(bool enabled) async {}

  @override
  Future<void> updateNotifications(bool enabled) async {}

  @override
  Future<void> logout() async {}

  @override
  Future<void> deleteAccount() async {}
}
