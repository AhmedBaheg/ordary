import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../manager/language_cubit.dart';
import 'language_option_card.dart';

/// Displays English and Arabic selectable option cards for [LanguageView].
class LanguageOptionsSection extends StatelessWidget {
  const LanguageOptionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<LanguageCubit>();

    return BlocBuilder<LanguageCubit, LanguageState>(
      buildWhen: (previous, current) => current is LanguageChanged,
      builder: (context, state) {
        final selectedCode = state is LanguageChanged
            ? state.locale.languageCode
            : cubit.currentLanguageCode;

        return Column(
          children: [
            LanguageOptionCard(
              title: l10n.languageEnglishOption,
              isSelected: selectedCode == LanguageCubit.englishCode,
              onTap: () => cubit.previewLanguage(LanguageCubit.englishCode),
            ),
            SizedBox(height: AppDimensions.spacingMd),
            LanguageOptionCard(
              title: l10n.languageArabicOption,
              isSelected: selectedCode == LanguageCubit.arabicCode,
              onTap: () => cubit.previewLanguage(LanguageCubit.arabicCode),
            ),
          ],
        );
      },
    );
  }
}
