import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/cart_bloc.dart';
import '../manager/cart_event.dart';
import '../manager/cart_state.dart';
import '../widgets/cart_red_header.dart';
import '../widgets/payment_address_coupon_section.dart';
import '../widgets/payment_bottom_actions.dart';
import '../widgets/payment_delivery_section.dart';
import '../widgets/payment_method_summary_section.dart';

/// Payment screen backed by [CartBloc] with delivery, address, coupon & submit.
class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  final _streetController = TextEditingController();
  final _buildingController = TextEditingController();
  final _apartmentController = TextEditingController();
  final _couponController = TextEditingController();

  @override
  void dispose() {
    _streetController.dispose();
    _buildingController.dispose();
    _apartmentController.dispose();
    _couponController.dispose();
    super.dispose();
  }

  void _showStatusSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocConsumer<CartBloc, CartState>(
        listenWhen: (prev, curr) =>
            curr.lastOrderScheduled != null &&
            prev.lastOrderScheduled != curr.lastOrderScheduled,
        listener: (context, state) => _showStatusSnack(
          state.lastOrderScheduled == true
              ? l10n.paymentOrderScheduled
              : l10n.paymentOrderConfirmed,
        ),
        builder: (context, state) {
          final bloc = context.read<CartBloc>();
          return Column(
            children: [
              CartRedHeader(
                title: l10n.paymentTitle,
                onBackTap: () => context.canPop()
                    ? context.pop()
                    : context.go(Routes.checkoutSummary),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
                  children: [
                    PaymentDeliverySection(
                      isHomeDelivery: state.isHomeDelivery,
                      onChanged: (v) =>
                          bloc.add(SelectDeliveryMethod(isHomeDelivery: v)),
                    ),
                    SizedBox(height: AppDimensions.spacingLg),
                    PaymentAddressCouponSection(
                      streetController: _streetController,
                      buildingController: _buildingController,
                      apartmentController: _apartmentController,
                      couponController: _couponController,
                      onApplyCoupon: () =>
                          _showStatusSnack(l10n.paymentCouponApplied),
                    ),
                    SizedBox(height: AppDimensions.spacingLg),
                    PaymentMethodSummarySection(
                      payment: state.payment,
                      isCashSelected: state.isCashSelected,
                      isHomeDelivery: state.isHomeDelivery,
                      onPaymentMethodChanged: (v) =>
                          bloc.add(SelectPaymentMethod(isCash: v)),
                    ),
                  ],
                ),
              ),
              PaymentBottomActions(
                onConfirmNow: () =>
                    bloc.add(const SubmitOrderRequested(isScheduled: false)),
                onScheduleOrder: () =>
                    bloc.add(const SubmitOrderRequested(isScheduled: true)),
              ),
            ],
          );
        },
      ),
    );
  }
}
