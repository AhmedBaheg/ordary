import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/auth_user_entity.dart';
import '../../domain/use_cases/create_account_use_case.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/reset_password_use_case.dart';
import '../../domain/use_cases/verify_otp_use_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// Manages login, registration, OTP verification, and password reset flows.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this._loginUseCase,
    required this._createAccountUseCase,
    required this._verifyOtpUseCase,
    required this._resetPasswordUseCase,
  }) : super(const AuthInitial()) {
    on<LoginSubmitted>(_onLogin);
    on<CreateAccountSubmitted>(_onCreateAccount);
    on<VerifyOtpSubmitted>(_onVerifyOtp);
    on<ResetPasswordSubmitted>(_onResetPassword);
  }

  final LoginUseCase _loginUseCase;
  final CreateAccountUseCase _createAccountUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> _onLogin(LoginSubmitted event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(
      phoneNumber: event.phoneNumber,
      password: event.password,
    );
    if (result is Success<AuthUserEntity>) {
      emit(AuthAuthenticated(user: result.data));
    } else if (result is Failure<AuthUserEntity>) {
      emit(AuthFailure(message: result.errorMessage));
    }
  }

  Future<void> _onCreateAccount(
    CreateAccountSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _createAccountUseCase(
      fullName: event.fullName,
      phoneNumber: event.phoneNumber,
      governorate: event.governorate,
      region: event.region,
      password: event.password,
    );
    if (result is Success<AuthUserEntity>) {
      emit(AuthAccountCreated(user: result.data));
    } else if (result is Failure<AuthUserEntity>) {
      emit(AuthFailure(message: result.errorMessage));
    }
  }

  Future<void> _onVerifyOtp(
    VerifyOtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _verifyOtpUseCase(otp: event.otp);
    if (result is Success<void>) {
      emit(const AuthOtpVerified());
    } else if (result is Failure<void>) {
      emit(AuthFailure(message: result.errorMessage));
    }
  }

  Future<void> _onResetPassword(
    ResetPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _resetPasswordUseCase(newPassword: event.newPassword);
    if (result is Success<void>) {
      emit(const AuthPasswordReset());
    } else if (result is Failure<void>) {
      emit(AuthFailure(message: result.errorMessage));
    }
  }
}
