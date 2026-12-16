import '../../domain/entities/profile_entity.dart';

/// Account action status emitted by [ProfileCubit].
enum ProfileActionStatus { idle, loggedOut, accountDeleted }

/// Immutable state holding user profile data and toggle flags.
class ProfileState {
  const ProfileState({
    this.profile,
    this.isLoaded = false,
    this.actionStatus = ProfileActionStatus.idle,
  });

  final ProfileEntity? profile;
  final bool isLoaded;
  final ProfileActionStatus actionStatus;

  ProfileState copyWith({
    ProfileEntity? profile,
    bool? isLoaded,
    ProfileActionStatus? actionStatus,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoaded: isLoaded ?? this.isLoaded,
      actionStatus: actionStatus ?? this.actionStatus,
    );
  }
}
