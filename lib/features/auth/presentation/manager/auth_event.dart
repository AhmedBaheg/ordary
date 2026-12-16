/// Base event for [AuthBloc].
sealed class AuthEvent {
  const AuthEvent();
}

final class LoginSubmitted extends AuthEvent {
  const LoginSubmitted({required this.phoneNumber, required this.password});

  final String phoneNumber;
  final String password;
}

final class CreateAccountSubmitted extends AuthEvent {
  const CreateAccountSubmitted({
    required this.fullName,
    required this.phoneNumber,
    required this.governorate,
    required this.region,
    required this.password,
  });

  final String fullName;
  final String phoneNumber;
  final String governorate;
  final String region;
  final String password;
}

final class VerifyOtpSubmitted extends AuthEvent {
  const VerifyOtpSubmitted({required this.otp});

  final String otp;
}

final class ResetPasswordSubmitted extends AuthEvent {
  const ResetPasswordSubmitted({required this.newPassword});

  final String newPassword;
}
