import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top brand header bar for the login screen with quick-signup action.
class LoginBrandHeader extends StatelessWidget {
  const LoginBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final badgeRadius = AppDimensions.headerIconContainer / 2;

    return Row(
      children: [
        InkWell(
          onTap: () => context.push(Routes.createAccount),
          borderRadius: BorderRadius.circular(badgeRadius),
          child: Container(
            width: AppDimensions.headerIconContainer,
            height: AppDimensions.headerIconContainer,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryLight,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.plusIcon,
              width: AppDimensions.plusIconSize,
              height: AppDimensions.plusIconSize,
            ),
          ),
        ),
        const Spacer(),
        Text(l10n.languageBrandTitle, style: AppTextStyles.headlineLarge),
      ],
    );
  }
}
