import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shared red AppBar header used in Checkout Summary and Payment screens.
class CartRedHeader extends StatelessWidget {
  const CartRedHeader({
    super.key,
    required this.title,
    required this.onBackTap,
    this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final VoidCallback onBackTap;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      color: AppColors.primary,
      child: SafeArea(
        bottom: false,
        child: Container(
          constraints: BoxConstraints(
            minHeight: AppDimensions.cartRedHeaderHeight,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homePaddingHorizontal,
            vertical: AppDimensions.spacingMd,
          ),
          child: Row(
            children: [
              Semantics(
                button: true,
                label: l10n.authPrevious,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onBackTap,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: AppDimensions.spacingSm,
                    ),
                    child: SvgPicture.asset(
                      AppAssets.backArrowIcon,
                      width: 10.w,
                      height: 17.h,
                      colorFilter: const ColorFilter.mode(
                        AppColors.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.onPrimary,
                  ),
                ),
              ),
              if (actionLabel != null)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onActionTap,
                  child: Text(
                    actionLabel!,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.secondaryLight,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
