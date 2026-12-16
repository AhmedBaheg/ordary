import '../../domain/entities/auth_user_entity.dart';

/// Base state for [AuthBloc].
sealed class AuthState {
  const AuthState();
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthAuthenticated extends AuthState {
  const AuthAuthenticated({required this.user});

  final AuthUserEntity user;
}

final class AuthAccountCreated extends AuthState {
  const AuthAccountCreated({required this.user});

  final AuthUserEntity user;
}

final class AuthOtpVerified extends AuthState {
  const AuthOtpVerified();
}

final class AuthPasswordReset extends AuthState {
  const AuthPasswordReset();
}

final class AuthFailure extends AuthState {
  const AuthFailure({required this.message});

  final String message;
}
