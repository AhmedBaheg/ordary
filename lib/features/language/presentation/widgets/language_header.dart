import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header bar displaying the brand title and language badge icon.
class LanguageHeader extends StatelessWidget {
  const LanguageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Row(
      children: [
        Container(
          width: AppDimensions.headerIconContainer,
          height: AppDimensions.headerIconContainer,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.secondaryLight,
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            AppAssets.languageIcon,
            width: AppDimensions.headerIconSize,
            height: AppDimensions.headerIconSize,
          ),
        ),
        const Spacer(),
        Text(l10n.languageBrandTitle, style: AppTextStyles.headlineLarge),
      ],
    );
  }
}
