import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/rewards_bloc.dart';
import '../manager/rewards_event.dart';
import '../manager/rewards_state.dart';
import '../widgets/points_hero_card.dart';
import '../widgets/points_history_row.dart';

/// Instant Points ("نقاط فورية") screen backed by [RewardsBloc].
class PointsView extends StatelessWidget {
  const PointsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.rewardsScaffold,
      body: SafeArea(
        child: BlocConsumer<RewardsBloc, RewardsState>(
          listenWhen: (p, c) =>
              p.feedback != c.feedback &&
              (c.feedback == RewardsFeedback.pointsConverted ||
                  c.feedback == RewardsFeedback.pointsEmpty),
          listener: (context, state) {
            final msg = state.feedback == RewardsFeedback.pointsConverted
                ? l10n.pointsConvertedFeedback
                : l10n.pointsEmptyConvertFeedback;
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg)));
            context.read<RewardsBloc>().add(const ClearRewardsFeedback());
          },
          builder: (context, state) {
            return Column(
              children: [
                AppPageHeader(
                  title: l10n.profileItemPoints,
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
                        PointsHeroCard(points: state.points),
                        SizedBox(height: AppDimensions.spacingLg),
                        Text(
                          l10n.pointsHistoryTitle,
                          style: AppTextStyles.titleLarge,
                        ),
                        SizedBox(height: AppDimensions.spacingXs),
                        for (final item in state.pointHistory)
                          PointsHistoryRow(item: item),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppDimensions.spacingMd,
                  ),
                  child: SizedBox(
                    width: 240.w,
                    child: AppPrimaryButton(
                      text: l10n.pointsConvertToWallet,
                      onPressed: () => context.read<RewardsBloc>().add(
                        const ConvertPointsRequested(),
                      ),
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
