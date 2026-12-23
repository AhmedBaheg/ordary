import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header bar for [OrdersView] with back navigation and title.
class OrdersHeader extends StatelessWidget {
  const OrdersHeader({super.key, required this.onBackTap});

  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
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
                  child: SvgPicture.asset(
                    AppAssets.backArrowIcon,
                    width: 10.w,
                    height: 17.h,
                  ),
                ),
              ),
              SizedBox(width: AppDimensions.spacingSm),
              Expanded(
                child: Text(l10n.ordersTitle, style: AppTextStyles.titleLarge),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homePaddingHorizontal,
          ),
          child: const Divider(
            height: 1,
            thickness: 1,
            color: AppColors.border,
          ),
        ),
      ],
    );
  }
}
