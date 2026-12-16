import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';

/// Single row inside Points History showing delta, order ID, date, & status.
class PointsHistoryRow extends StatelessWidget {
  const PointsHistoryRow({super.key, required this.item});

  final PointHistoryEntity item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final muted = AppTextStyles.caption.copyWith(
      color: AppColors.textSecondary,
    );

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.pointsPlusEntry(item.pointsDelta),
                      style: AppTextStyles.homeSectionTitle,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.ordersNumberLabel(item.orderNumber),
                      style: muted,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.dateTime,
                    textDirection: TextDirection.ltr,
                    style: muted,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    l10n.pointsCreditBadge,
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.rewardsCreditGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, thickness: 1, color: AppColors.border),
      ],
    );
  }
}
