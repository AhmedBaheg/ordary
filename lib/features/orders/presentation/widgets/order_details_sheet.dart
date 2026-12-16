import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../domain/entities/order_entity.dart';
import 'orders_status_theme.dart';

/// Modal bottom sheet showing full summary details for a tapped [OrderEntity].
class OrderDetailsSheet extends StatelessWidget {
  const OrderDetailsSheet({super.key, required this.order});

  final OrderEntity order;

  static Future<void> show(BuildContext context, OrderEntity order) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusSheet),
        ),
      ),
      builder: (_) => OrderDetailsSheet(order: order),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;
    final style = OrdersStatusStyle.of(order.status, l10n);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ordersDetailsTitle, style: AppTextStyles.titleLarge),
            SizedBox(height: AppDimensions.spacingMd),
            _infoRow(order.localizedTitle(lang), '#${order.orderNumber}'),
            SizedBox(height: 8.h),
            _infoRow(l10n.ordersDetailsStatusLabel, style.badgeLabel),
            SizedBox(height: 8.h),
            _infoRow(
              l10n.ordersDetailsDateLabel,
              order.localizedDateTime(lang),
            ),
            SizedBox(height: 8.h),
            _infoRow(
              l10n.ordersDetailsTotalLabel,
              '${order.price} ${l10n.productDetailsCurrency}',
            ),
            SizedBox(height: AppDimensions.spacingLg),
            AppPrimaryButton(
              text: l10n.ordersCloseAction,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
        SizedBox(width: AppDimensions.spacingSm),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTextStyles.homeCardTitle,
          ),
        ),
      ],
    );
  }
}
