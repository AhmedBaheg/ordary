import 'package:flutter/material.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/widgets/app_primary_button.dart';

/// Pinned bottom Confirm Order and Schedule Order dual buttons on PaymentView.
class PaymentBottomActions extends StatelessWidget {
  const PaymentBottomActions({
    super.key,
    required this.onConfirmNow,
    required this.onScheduleOrder,
  });

  final VoidCallback onConfirmNow;
  final VoidCallback onScheduleOrder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.homePaddingHorizontal,
          AppDimensions.spacingSm,
          AppDimensions.homePaddingHorizontal,
          AppDimensions.spacingLg,
        ),
        child: Row(
          children: [
            Expanded(
              child: AppPrimaryButton(
                text: l10n.paymentConfirmNow,
                height: AppDimensions.paymentActionHeight,
                onPressed: onConfirmNow,
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: AppPrimaryButton(
                text: l10n.paymentScheduleOrder,
                height: AppDimensions.paymentActionHeight,
                onPressed: onScheduleOrder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
