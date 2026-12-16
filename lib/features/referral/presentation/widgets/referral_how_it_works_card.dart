import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Bottom expandable/tappable card explaining how the referral program works.
class ReferralHowItWorksCard extends StatelessWidget {
  const ReferralHowItWorksCard({super.key, required this.rewardAmount});

  final int rewardAmount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return InkWell(
      onTap: () => _showDetailsDialog(context, l10n),
      borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      child: Container(
        constraints: BoxConstraints(
          minHeight: AppDimensions.referralHowItWorksHeight,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingMd,
          vertical: AppDimensions.spacingSm,
        ),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                l10n.referralHowItWorksTitle,
                style: AppTextStyles.homeStoreTitle,
              ),
            ),
            Container(
              width: 22.r,
              height: 22.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 1.5),
              ),
              alignment: Alignment.center,
              child: Text('i', style: AppTextStyles.homeBannerCta),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetailsDialog(BuildContext context, AppLocalizations l10n) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.referralHowItWorksTitle),
        content: Text(l10n.referralHowItWorksBody(rewardAmount)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.ordersCloseAction),
          ),
        ],
      ),
    );
  }
}
