import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../onboarding/domain/entities/selected_location_entity.dart';
import '../manager/custom_order_bloc.dart';
import '../manager/custom_order_event.dart';
import '../manager/custom_order_state.dart';
import '../widgets/custom_order_body.dart';
import '../widgets/custom_order_controllers.dart';

/// Two-step Custom Order ("اطلب") view supporting person and store errands.
class CustomOrderView extends StatefulWidget {
  const CustomOrderView({super.key});

  @override
  State<CustomOrderView> createState() => _CustomOrderViewState();
}

class _CustomOrderViewState extends State<CustomOrderView> {
  final _formKey = GlobalKey<FormState>();
  final _controllers = CustomOrderControllers();

  @override
  void initState() {
    super.initState();
    context.read<CustomOrderBloc>().add(const ResetCustomOrderFlow());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final state = context.read<CustomOrderBloc>().state;
      _controllers.seedDefaults(
        state.defaults,
        AppLocalizations.of(context).localeName,
      );
    });
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  Future<void> _pickLocation(bool isPickup) async {
    final bloc = context.read<CustomOrderBloc>();
    final picked = await context.push<SelectedLocationEntity>(
      Routes.locationPicker,
    );
    if (!mounted || picked == null) return;
    bloc.add(
      isPickup
          ? UpdatePickupAddress(picked.address)
          : UpdateDestinationAddress(picked.address),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: BlocConsumer<CustomOrderBloc, CustomOrderState>(
        listenWhen: (p, c) =>
            p.defaults != c.defaults ||
            (p.status != c.status && c.status == CustomOrderStatus.submitted),
        listener: (context, state) {
          _controllers.seedDefaults(state.defaults, l10n.localeName);
          if (state.status == CustomOrderStatus.submitted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.customOrderSubmitted)));
            context.pop();
          }
        },
        builder: (context, state) {
          final bloc = context.read<CustomOrderBloc>();
          return CustomOrderBody(
            formKey: _formKey,
            controllers: _controllers,
            state: state,
            onBackTap: () => context.pop(),
            onTabSelected: (t) => bloc.add(SelectCustomOrderTab(t)),
            onDestinationChanged: (t) =>
                bloc.add(SelectCustomOrderDestination(t)),
            onPickLocation: _pickLocation,
            onActionPressed: () =>
                _controllers.handlePrimaryAction(context, _formKey, state),
          );
        },
      ),
    );
  }
}
