import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/profile_cubit.dart';
import '../manager/profile_state.dart';
import '../widgets/profile_delete_dialog.dart';
import '../widgets/profile_menu_actions.dart';
import '../widgets/profile_menu_header.dart';
import '../widgets/profile_menu_primary_sections.dart';
import '../widgets/profile_menu_secondary_sections.dart';

/// Menu & Account overview screen backed by [ProfileCubit].
class ProfileMenuView extends StatelessWidget {
  const ProfileMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listenWhen: (p, c) =>
            p.actionStatus != c.actionStatus &&
            c.actionStatus != ProfileActionStatus.idle,
        listener: (context, state) {
          if (state.actionStatus == ProfileActionStatus.accountDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.profileDeletedFeedback)),
            );
          }
          context.read<ProfileCubit>().clearActionStatus();
          context.go(Routes.login);
        },
        builder: (context, state) {
          final cubit = context.read<ProfileCubit>();
          final profile = state.profile;
          void showComingSoon() => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.homePlaceholderSubtitle)));
          return SingleChildScrollView(
            padding: EdgeInsets.only(bottom: AppDimensions.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfileMenuHeader(
                  title: profile?.localizedTitle(lang) ?? '',
                  subtitle: profile?.localizedFullName(lang) ?? '',
                ),
                SizedBox(height: AppDimensions.spacingMd),
                ...buildPrimaryProfileSections(
                  context,
                  l10n,
                  profile,
                  showComingSoon,
                ),
                SizedBox(height: AppDimensions.spacingMd),
                ...buildSecondaryProfileSections(context, l10n, showComingSoon),
                SizedBox(height: AppDimensions.spacingLg),
                ProfileMenuActions(
                  onLogoutTap: cubit.logout,
                  onDeleteTap: () =>
                      ProfileDeleteDialog.show(context, cubit.deleteAccount),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
