import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';
import 'coupon_card.dart';
import 'coupons_apply_box.dart';
import 'coupons_hero_banner.dart';

/// Scrollable body for [CouponsView] showing hero banner, cards, & apply box.
class CouponsBody extends StatelessWidget {
  const CouponsBody({
    super.key,
    required this.coupons,
    required this.controller,
    required this.onCopyCode,
    required this.onApply,
  });

  final List<CouponEntity> coupons;
  final TextEditingController controller;
  final ValueChanged<String> onCopyCode;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const CouponsHeroBanner(),
          SizedBox(height: AppDimensions.spacingLg),
          Text(
            l10n.couponsAvailableTitle,
            style: AppTextStyles.homeSectionTitle,
          ),
          SizedBox(height: AppDimensions.spacingSm),
          for (final coupon in coupons) ...[
            CouponCard(
              coupon: coupon,
              onCopyCode: () => onCopyCode(coupon.code),
            ),
            SizedBox(height: AppDimensions.spacingSm),
          ],
          SizedBox(height: AppDimensions.spacingSm),
          CouponsApplyBox(controller: controller, onApply: onApply),
        ],
      ),
    );
  }
}
