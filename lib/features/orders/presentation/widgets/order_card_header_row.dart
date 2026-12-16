import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/order_entity.dart';
import 'orders_status_theme.dart';

/// Upper row of [OrderCard] displaying thumbnail, info, and status pill badge.
class OrderCardHeaderRow extends StatelessWidget {
  const OrderCardHeaderRow({
    super.key,
    required this.order,
    required this.statusStyle,
  });

  final OrderEntity order;
  final OrdersStatusStyle statusStyle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final muted = AppTextStyles.caption.copyWith(color: AppColors.textMuted);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildThumbnail(l10n),
        SizedBox(width: AppDimensions.spacingSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                order.localizedTitle(lang),
                style: AppTextStyles.homeStoreTitle,
              ),
              SizedBox(height: 4.h),
              Text(l10n.ordersNumberLabel(order.orderNumber), style: muted),
              SizedBox(height: 6.h),
              Text(
                '${order.price} ${l10n.productDetailsCurrency}',
                style: AppTextStyles.homeCardTitle,
              ),
            ],
          ),
        ),
        SizedBox(width: AppDimensions.spacingTiny),
        Container(
          constraints: BoxConstraints(
            minWidth: AppDimensions.ordersBadgeWidth,
            minHeight: AppDimensions.ordersBadgeHeight,
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: statusStyle.badgeBackground,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          alignment: Alignment.center,
          child: Text(
            statusStyle.badgeLabel,
            style: AppTextStyles.caption.copyWith(
              color: statusStyle.accentColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThumbnail(AppLocalizations l10n) {
    return Container(
      width: AppDimensions.ordersImageSize,
      height: AppDimensions.ordersImageSize,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            l10n.checkoutImageWord,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            l10n.ordersImageEnWord,
            style: AppTextStyles.caption.copyWith(fontSize: 9.sp),
          ),
        ],
      ),
    );
  }
}
