import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'referral_code_box.dart';
import 'referral_hero_illustration.dart';
import 'referral_how_it_works_card.dart';

/// Scrollable body content for [ReferralView].
class ReferralBody extends StatelessWidget {
  const ReferralBody({
    super.key,
    required this.code,
    required this.rewardAmount,
    required this.onCopyCode,
    required this.onShareCode,
  });

  final String code;
  final int rewardAmount;
  final VoidCallback onCopyCode;
  final VoidCallback onShareCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
      child: Column(
        children: [
          SizedBox(height: AppDimensions.spacingXs),
          const ReferralHeroIllustration(),
          SizedBox(height: AppDimensions.spacingMd),
          Text(l10n.referralEarnCaption, style: AppTextStyles.linkBold),
          SizedBox(height: 6.h),
          Text(
            l10n.referralRateHeadline(rewardAmount),
            style: AppTextStyles.headlineMedium,
          ),
          SizedBox(height: AppDimensions.spacingMd),
          Text(
            l10n.referralInviteHeadline,
            style: AppTextStyles.displayMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6.h),
          Text(
            l10n.referralInviteSubtitle,
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppDimensions.spacingLg),
          ReferralCodeBox(code: code, onCopyTap: onCopyCode),
          SizedBox(height: AppDimensions.spacingMd),
          _shareButton(),
          SizedBox(height: AppDimensions.spacingLg),
          ReferralHowItWorksCard(rewardAmount: rewardAmount),
        ],
      ),
    );
  }

  Widget _shareButton() {
    return InkWell(
      onTap: onShareCode,
      borderRadius: BorderRadius.circular(
        AppDimensions.referralShareButtonSize,
      ),
      child: Container(
        width: AppDimensions.referralShareButtonSize,
        height: AppDimensions.referralShareButtonSize,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          AppAssets.shareIcon,
          width: 22.r,
          height: 22.r,
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
