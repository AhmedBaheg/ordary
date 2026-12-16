import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Top header with back arrow and title on [CartItemsView].
class CartItemsHeader extends StatelessWidget {
  const CartItemsHeader({super.key, required this.onBackTap});

  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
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
            child: Text(l10n.cartTitle, style: AppTextStyles.titleLarge),
          ),
        ],
      ),
    );
  }
}
