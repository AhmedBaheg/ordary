import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'referral_dashed_border_painter.dart';

/// Dashed-border referral code container with inline copy CTA.
class ReferralCodeBox extends StatelessWidget {
  const ReferralCodeBox({
    super.key,
    required this.code,
    required this.onCopyTap,
  });

  final String code;
  final VoidCallback onCopyTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.referralPersonalCodeLabel, style: AppTextStyles.caption),
        SizedBox(height: AppDimensions.spacingXs),
        CustomPaint(
          foregroundPainter: ReferralDashedBorderPainter(
            color: AppColors.primary,
            radius: AppDimensions.radiusLg,
          ),
          child: Container(
            height: AppDimensions.referralCodeBoxHeight,
            padding: EdgeInsets.symmetric(horizontal: AppDimensions.spacingSm),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      code,
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.titleLarge,
                    ),
                  ),
                ),
                SizedBox(
                  width: AppDimensions.referralCopyWidth,
                  height: AppDimensions.referralCopyHeight,
                  child: ElevatedButton(
                    onPressed: onCopyTap,
                    child: Text(
                      l10n.referralCopyAction,
                      style: AppTextStyles.buttonCompact,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
