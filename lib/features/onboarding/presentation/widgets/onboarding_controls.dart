import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';

/// Pagination dots and bottom Next/Skip action controls for onboarding.
class OnboardingControls extends StatelessWidget {
  const OnboardingControls({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.onNext,
    required this.onSkip,
  });

  final int currentIndex;
  final int totalCount;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showSkip = currentIndex > 0;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.onboardingPaddingHorizontal,
      ),
      child: Column(
        children: [
          _buildDots(),
          SizedBox(height: 110.h),
          if (showSkip)
            Row(
              children: [
                TextButton(
                  onPressed: onSkip,
                  child: Text(
                    l10n.skip,
                    style: AppTextStyles.button.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: AppDimensions.onboardingActionWidth,
                  child: AppPrimaryButton(
                    text: l10n.next,
                    height: AppDimensions.buttonHeightMedium,
                    borderRadius: AppDimensions.radiusLg,
                    onPressed: onNext,
                  ),
                ),
              ],
            )
          else
            AppPrimaryButton(
              text: l10n.next,
              height: AppDimensions.buttonHeightMedium,
              borderRadius: AppDimensions.radiusLg,
              onPressed: onNext,
            ),
        ],
      ),
    );
  }

  Widget _buildDots() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalCount, (index) {
          final isActive = index == currentIndex;
          final size = isActive
              ? AppDimensions.dotActiveSize
              : AppDimensions.dotInactiveSize;

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.dotSpacing / 2,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? AppColors.primary : AppColors.border,
              ),
            ),
          );
        }),
      ),
    );
  }
}
