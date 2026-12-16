import '../../models/auth_user_model.dart';

/// Mock local data source simulating authentication responses for UI flows.
abstract interface class MockAuthLocalDataSource {
  Future<AuthUserModel> login({
    required String phoneNumber,
    required String password,
  });

  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String governorate,
    required String region,
  });

  Future<void> verifyOtp({required String otp});

  Future<void> resetPassword({required String newPassword});
}

class MockAuthLocalDataSourceImpl implements MockAuthLocalDataSource {
  const MockAuthLocalDataSourceImpl();

  @override
  Future<AuthUserModel> login({
    required String phoneNumber,
    required String password,
  }) async {
    return AuthUserModel(
      id: 'mock_user_1',
      fullName: 'Ordary User',
      phoneNumber: phoneNumber,
    );
  }

  @override
  Future<AuthUserModel> createAccount({
    required String fullName,
    required String phoneNumber,
    required String governorate,
    required String region,
  }) async {
    return AuthUserModel(
      id: 'mock_user_new',
      fullName: fullName,
      phoneNumber: phoneNumber,
      governorate: governorate,
      region: region,
    );
  }

  @override
  Future<void> verifyOtp({required String otp}) async {}

  @override
  Future<void> resetPassword({required String newPassword}) async {}
}
