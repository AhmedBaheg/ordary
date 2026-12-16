import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/use_cases/profile_use_cases.dart';
import 'profile_state.dart';

/// Manages user profile data, setting toggles, logout, and deletion via Cubit.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required this._getProfileUseCase,
    required this._preferencesUseCase,
    required this._accountActionsUseCase,
  }) : super(const ProfileState());

  final GetProfileUseCase _getProfileUseCase;
  final UpdateProfilePreferencesUseCase _preferencesUseCase;
  final ProfileAccountActionsUseCase _accountActionsUseCase;

  Future<void> loadProfile() async {
    final result = await _getProfileUseCase();
    if (result is Success<ProfileEntity>) {
      emit(state.copyWith(profile: result.data, isLoaded: true));
    }
  }

  Future<void> toggleDarkMode() async {
    final current = state.profile;
    if (current == null) return;
    final next = !current.isDarkMode;
    emit(state.copyWith(profile: current.copyWith(isDarkMode: next)));
    await _preferencesUseCase.setDarkMode(next);
  }

  Future<void> toggleNotifications() async {
    final current = state.profile;
    if (current == null) return;
    final next = !current.isNotificationsEnabled;
    emit(
      state.copyWith(profile: current.copyWith(isNotificationsEnabled: next)),
    );
    await _preferencesUseCase.setNotifications(next);
  }

  Future<void> logout() async {
    await _accountActionsUseCase.logout();
    emit(state.copyWith(actionStatus: ProfileActionStatus.loggedOut));
  }

  Future<void> deleteAccount() async {
    await _accountActionsUseCase.deleteAccount();
    emit(state.copyWith(actionStatus: ProfileActionStatus.accountDeleted));
  }

  void clearActionStatus() {
    if (state.actionStatus != ProfileActionStatus.idle) {
      emit(state.copyWith(actionStatus: ProfileActionStatus.idle));
    }
  }
}
