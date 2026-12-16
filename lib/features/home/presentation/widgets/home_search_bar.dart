import 'package:flutter/material.dart';

import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/widgets/app_search_bar.dart';

/// Rounded search input on the Home screen for products and stores.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key, this.onChanged, this.onSubmitted});

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppSearchBar(
      hintText: l10n.homeSearchHint,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
    );
  }
}
