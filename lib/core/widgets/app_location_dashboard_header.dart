import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../features/onboarding/presentation/manager/location_bloc.dart';
import '../assets/app_assets.dart';
import '../constants/app_dimensions.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Shared top header displaying active delivery location and dashboard icon.
class AppLocationDashboardHeader extends StatelessWidget {
  const AppLocationDashboardHeader({
    super.key,
    required this.onDashboardTap,
    this.onLocationTap,
    this.showPinIcon = false,
  });

  final VoidCallback onDashboardTap;
  final VoidCallback? onLocationTap;
  final bool showPinIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onLocationTap,
            child: BlocBuilder<LocationBloc, LocationState>(
              builder: (context, state) {
                final saved = state.location.address.trim();
                final address = saved.isNotEmpty
                    ? saved
                    : l10n.homeDefaultAddress;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showPinIcon) ...[
                      SvgPicture.asset(
                        AppAssets.locationIcon,
                        width: 18.w,
                        height: 24.h,
                        colorFilter: const ColorFilter.mode(
                          AppColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spacingTiny),
                    ],
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.homeYourLocation,
                            style: showPinIcon
                                ? AppTextStyles.caption
                                : AppTextStyles.homeCardTitle,
                          ),
                          Text(
                            address,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: showPinIcon
                                ? AppTextStyles.homeCardTitle
                                : AppTextStyles.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        Semantics(
          button: true,
          label: l10n.restaurantsDashboardLabel,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onDashboardTap,
            child: SvgPicture.asset(
              AppAssets.dashboardIcon,
              width: AppDimensions.restaurantsDashboardIconSize,
              height: AppDimensions.restaurantsDashboardIconSize,
              colorFilter: const ColorFilter.mode(
                AppColors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
