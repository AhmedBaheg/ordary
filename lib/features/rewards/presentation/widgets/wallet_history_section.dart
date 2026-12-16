import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/rewards_entity.dart';
import 'wallet_empty_state.dart';
import 'wallet_transaction_row.dart';

/// Wallet transaction log section with filter dropdown & empty fallback.
class WalletHistorySection extends StatelessWidget {
  const WalletHistorySection({
    super.key,
    required this.transactions,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final List<WalletTransactionEntity> transactions;
  final WalletFilterType selectedFilter;
  final ValueChanged<WalletFilterType> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.walletHistoryTitle, style: AppTextStyles.titleLarge),
        SizedBox(height: AppDimensions.spacingMd),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: PopupMenuButton<WalletFilterType>(
            initialValue: selectedFilter,
            onSelected: onFilterChanged,
            itemBuilder: (_) => [
              PopupMenuItem(
                value: WalletFilterType.all,
                child: Text(l10n.walletFilterAll),
              ),
              PopupMenuItem(
                value: WalletFilterType.credit,
                child: Text(l10n.walletFilterCredits),
              ),
              PopupMenuItem(
                value: WalletFilterType.debit,
                child: Text(l10n.walletFilterDebits),
              ),
            ],
            child: _filterButton(l10n),
          ),
        ),
        SizedBox(height: AppDimensions.spacingLg),
        if (transactions.isEmpty)
          const WalletEmptyState()
        else
          for (final tx in transactions) WalletTransactionRow(transaction: tx),
      ],
    );
  }

  Widget _filterButton(AppLocalizations l10n) => Container(
    width: 105.w,
    height: 42.h,
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      border: Border.all(color: AppColors.border),
    ),
    alignment: Alignment.center,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.walletFilterButton, style: AppTextStyles.homeCardTitle),
        SizedBox(width: 4.w),
        Icon(Icons.keyboard_arrow_down, size: 16.r, color: AppColors.textMuted),
      ],
    ),
  );
}
