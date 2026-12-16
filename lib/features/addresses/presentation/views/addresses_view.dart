import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../../../onboarding/presentation/manager/location_bloc.dart';
import '../widgets/addresses_empty_body.dart';
import '../widgets/addresses_saved_card.dart';

/// Addresses ("العناوين") screen wired to [LocationBloc].
class AddressesView extends StatelessWidget {
  const AddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.profileItemAddresses,
              onBackTap: () => context.pop(),
            ),
            Expanded(
              child: BlocBuilder<LocationBloc, LocationState>(
                builder: (context, state) {
                  final address = state.location.address.trim();
                  if (address.isEmpty) {
                    return AddressesEmptyBody(
                      onAddTap: () => context.push(Routes.locationPicker),
                    );
                  }
                  return AddressesSavedCard(
                    address: address,
                    onChangeTap: () => context.push(Routes.locationPicker),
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
