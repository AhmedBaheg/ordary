import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../manager/referral_bloc.dart';
import '../manager/referral_state.dart';
import '../widgets/referral_body.dart';

/// Invite & Earn ("الدعوة والربح") screen backed by [ReferralBloc].
class ReferralView extends StatelessWidget {
  const ReferralView({super.key});

  void _copy(BuildContext context, String text, String feedback) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(feedback)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.profileItemInvite,
              onBackTap: () => context.pop(),
            ),
            Expanded(
              child: BlocBuilder<ReferralBloc, ReferralState>(
                builder: (context, state) {
                  final info = state.info;
                  if (info == null) return const SizedBox.shrink();
                  final code = info.referralCode;
                  final msg = l10n.referralCopiedFeedback(code);
                  return ReferralBody(
                    code: code,
                    rewardAmount: info.rewardAmount,
                    onCopyCode: () => _copy(context, code, msg),
                    onShareCode: () =>
                        _copy(context, l10n.referralShareMessage(code), msg),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
