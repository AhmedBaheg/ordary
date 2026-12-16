import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';

/// Single transaction entry row displayed inside [WalletHistorySection].
class WalletTransactionRow extends StatelessWidget {
  const WalletTransactionRow({super.key, required this.transaction});

  final WalletTransactionEntity transaction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppDimensions.spacingXs),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.localizedTitle(l10n.localeName),
                  style: AppTextStyles.homeCardTitle,
                ),
                Text(transaction.dateTime, style: AppTextStyles.caption),
              ],
            ),
          ),
          Text(
            '+${l10n.profileWalletValue(transaction.amount)}',
            style: AppTextStyles.homeCardTitle.copyWith(
              color: AppColors.rewardsCreditGreen,
            ),
          ),
        ],
      ),
    );
  }
}
