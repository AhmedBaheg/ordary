import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../manager/profile_cubit.dart';
import '../manager/profile_state.dart';
import '../widgets/profile_delete_dialog.dart';
import '../widgets/profile_settings_card.dart';
import '../widgets/profile_settings_header.dart';

/// Account settings screen managing dark mode, notifications, & deletion.
class ProfileSettingsView extends StatelessWidget {
  const ProfileSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listenWhen: (p, c) =>
            p.actionStatus != c.actionStatus &&
            c.actionStatus == ProfileActionStatus.accountDeleted,
        listener: (context, _) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.profileDeletedFeedback)));
          context.read<ProfileCubit>().clearActionStatus();
          context.go(Routes.login);
        },
        builder: (context, state) {
          final cubit = context.read<ProfileCubit>();
          final p = state.profile;
          return SingleChildScrollView(
            child: Column(
              children: [
                ProfileSettingsHeader(
                  title: p?.localizedTitle(lang) ?? '',
                  tierLabel: p?.localizedTier(lang) ?? '',
                  onBackTap: () => context.pop(),
                ),
                Padding(
                  padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
                  child: Column(
                    children: [
                      ProfileSettingsCard(
                        isDarkMode: p?.isDarkMode ?? false,
                        isNotificationsEnabled:
                            p?.isNotificationsEnabled ?? true,
                        onToggleDarkMode: cubit.toggleDarkMode,
                        onToggleNotifications: cubit.toggleNotifications,
                        onChangePasswordTap: () =>
                            context.push(Routes.forgotPassword),
                      ),
                      SizedBox(height: 30.h),
                      _deleteButton(context, l10n, cubit),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _deleteButton(
    BuildContext context,
    AppLocalizations l10n,
    ProfileCubit cubit,
  ) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => ProfileDeleteDialog.show(context, cubit.deleteAccount),
    child: Container(
      width: double.infinity,
      height: AppDimensions.profileButtonHeight,
      decoration: BoxDecoration(
        color: AppColors.ordersCancelledLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      ),
      alignment: Alignment.center,
      child: Text(
        l10n.profileDeleteAccount,
        style: AppTextStyles.homeCardTitle.copyWith(
          color: AppColors.ordersCancelled,
        ),
      ),
    ),
  );
}
