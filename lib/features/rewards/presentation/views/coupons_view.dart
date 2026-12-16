import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../manager/rewards_bloc.dart';
import '../manager/rewards_event.dart';
import '../manager/rewards_state.dart';
import '../widgets/coupons_body.dart';

/// Coupons ("كوبونات الخصم") screen displaying available promo codes.
class CouponsView extends StatefulWidget {
  const CouponsView({super.key});

  @override
  State<CouponsView> createState() => _CouponsViewState();
}

class _CouponsViewState extends State<CouponsView> {
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _copyCode(BuildContext context, String code) {
    final l10n = AppLocalizations.of(context);
    unawaited(Clipboard.setData(ClipboardData(text: code)));
    _couponController.text = code;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.couponsCopiedFeedback(code))));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.rewardsScaffold,
      body: SafeArea(
        child: BlocConsumer<RewardsBloc, RewardsState>(
          listenWhen: (p, c) =>
              p.feedback != c.feedback &&
              (c.feedback == RewardsFeedback.couponApplied ||
                  c.feedback == RewardsFeedback.couponInvalid),
          listener: (context, state) {
            final msg = state.feedback == RewardsFeedback.couponApplied
                ? l10n.paymentCouponApplied
                : l10n.couponsInvalidCode;
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(SnackBar(content: Text(msg)));
            context.read<RewardsBloc>().add(const ClearRewardsFeedback());
          },
          builder: (context, state) => Column(
            children: [
              AppPageHeader(
                title: l10n.profileItemCoupons,
                onBackTap: () => context.pop(),
              ),
              Expanded(
                child: CouponsBody(
                  coupons: state.coupons,
                  controller: _couponController,
                  onCopyCode: (code) => _copyCode(context, code),
                  onApply: () => context.read<RewardsBloc>().add(
                    ApplyCouponRequested(_couponController.text),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
