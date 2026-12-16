import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/onboarding_storage.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/location_bloc.dart';
import '../widgets/location_error_mapper.dart';
import '../widgets/location_permission_card.dart';
import '../widgets/location_pin_badge.dart';

/// First-launch location permission prompt preceding the map picker.
class LocationPermissionView extends StatelessWidget {
  const LocationPermissionView({super.key});

  Future<void> _skipPermission(BuildContext context) async {
    await OnboardingStorage.markLocationPermissionSeen();
    if (context.mounted) {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<LocationBloc, LocationState>(
        listener: (context, state) async {
          if (state.status == LocationStatus.ready) {
            await OnboardingStorage.markLocationPermissionSeen();
            if (context.mounted) {
              context.go(Routes.locationPicker);
            }
          } else if (state.status == LocationStatus.permissionDenied ||
              state.status == LocationStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(localizedLocationError(l10n, state.errorCode)),
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.onboardingPaddingHorizontal,
                  ),
                  sliver: SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(
                      children: [
                        SizedBox(height: AppDimensions.spacingSection),
                        const LocationPinBadge(),
                        SizedBox(height: AppDimensions.spacingLg),
                        Text(
                          l10n.locationPermissionTitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.displayMedium,
                        ),
                        SizedBox(height: AppDimensions.spacingMd),
                        Text(
                          l10n.locationPermissionSubtitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: AppDimensions.spacingXl),
                        const LocationPermissionCard(),
                        const Spacer(),
                        SizedBox(height: AppDimensions.spacingLg),
                        AppPrimaryButton(
                          text: l10n.locationAllowButton,
                          height: AppDimensions.buttonHeightMedium,
                          borderRadius: AppDimensions.radiusLg,
                          isLoading: state.status == LocationStatus.loading,
                          onPressed: () {
                            context.read<LocationBloc>().add(
                              RequestCurrentLocation(
                                languageCode: l10n.localeName,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: AppDimensions.spacingMd),
                        TextButton(
                          onPressed: () => _skipPermission(context),
                          child: Text(
                            l10n.locationNotNow,
                            style: AppTextStyles.button.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        SizedBox(height: AppDimensions.spacingActionGap),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
