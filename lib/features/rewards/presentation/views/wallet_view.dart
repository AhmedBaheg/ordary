import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../manager/rewards_bloc.dart';
import '../manager/rewards_event.dart';
import '../manager/rewards_state.dart';
import '../widgets/wallet_balance_card.dart';
import '../widgets/wallet_history_section.dart';

/// Wallet ("المحفظة") screen displaying balance card and transaction log.
class WalletView extends StatelessWidget {
  const WalletView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.rewardsScaffold,
      body: SafeArea(
        child: BlocBuilder<RewardsBloc, RewardsState>(
          builder: (context, state) {
            return Column(
              children: [
                AppPageHeader(
                  title: l10n.profileItemWallet,
                  onBackTap: () => context.pop(),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(
                      AppDimensions.homePaddingHorizontal,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WalletBalanceCard(balance: state.walletBalance),
                        SizedBox(height: AppDimensions.spacingLg),
                        WalletHistorySection(
                          transactions: state.filteredTransactions,
                          selectedFilter: state.walletFilter,
                          onFilterChanged: (filter) => context
                              .read<RewardsBloc>()
                              .add(SelectWalletFilter(filter)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
