import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../onboarding/presentation/manager/location_bloc.dart';
import 'payment_coupon_box.dart';

/// Address inputs and discount coupon field section on the Payment screen.
class PaymentAddressCouponSection extends StatelessWidget {
  const PaymentAddressCouponSection({
    super.key,
    required this.streetController,
    required this.buildingController,
    required this.apartmentController,
    required this.couponController,
    required this.onApplyCoupon,
  });

  final TextEditingController streetController;
  final TextEditingController buildingController;
  final TextEditingController apartmentController;
  final TextEditingController couponController;
  final VoidCallback onApplyCoupon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.paymentAddressLabel, style: AppTextStyles.homeStoreTitle),
        SizedBox(height: AppDimensions.spacingSm),
        GestureDetector(
          onTap: () => context.push(Routes.locationPicker),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.inputPaddingHorizontal,
              vertical: AppDimensions.inputPaddingVertical,
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: BlocBuilder<LocationBloc, LocationState>(
              builder: (context, state) {
                final saved = state.location.address.trim();
                final address = saved.isNotEmpty
                    ? saved
                    : l10n.homeDefaultAddress;
                return Text(address, style: AppTextStyles.bodySmall);
              },
            ),
          ),
        ),
        SizedBox(height: AppDimensions.spacingSm),
        TextField(
          controller: streetController,
          style: AppTextStyles.bodyMedium,
          decoration: InputDecoration(
            hintText: l10n.paymentStreetHint,
            hintStyle: AppTextStyles.caption,
          ),
        ),
        SizedBox(height: AppDimensions.spacingSm),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: buildingController,
                style: AppTextStyles.bodyMedium,
                decoration: InputDecoration(
                  hintText: l10n.paymentBuildingHint,
                  hintStyle: AppTextStyles.caption,
                ),
              ),
            ),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(
              child: TextField(
                controller: apartmentController,
                style: AppTextStyles.bodyMedium,
                decoration: InputDecoration(
                  hintText: l10n.paymentApartmentHint,
                  hintStyle: AppTextStyles.caption,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spacingLg),
        PaymentCouponBox(controller: couponController, onApply: onApplyCoupon),
      ],
    );
  }
}
