import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/order_entity.dart';
import 'order_card_header_row.dart';
import 'orders_status_theme.dart';

/// Order summary card styled per active [OrderStatus] accent color.
class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onViewDetails,
  });

  final OrderEntity order;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final style = OrdersStatusStyle.of(order.status, l10n);

    return Container(
      padding: EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderCardHeaderRow(order: order, statusStyle: style),
          SizedBox(height: AppDimensions.spacingMd),
          const Divider(height: 1, thickness: 1, color: AppColors.border),
          SizedBox(height: AppDimensions.spacingMd),
          Text(
            order.localizedStatusNote(lang),
            style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Expanded(
                child: Text(
                  order.localizedDateTime(lang),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onViewDetails,
                child: Text(
                  l10n.ordersViewDetails,
                  style: AppTextStyles.homeBannerCta.copyWith(
                    color: style.accentColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
