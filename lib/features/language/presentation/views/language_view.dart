import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/language_cubit.dart';
import '../widgets/language_header.dart';
import '../widgets/language_options_section.dart';

/// First-launch language selection screen for Arabic and English.
class LanguageView extends StatelessWidget {
  const LanguageView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<LanguageCubit, LanguageState>(
        listenWhen: (previous, current) => current is LanguageFailure,
        listener: (context, state) {
          if (state is LanguageFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.pagePaddingHorizontal,
                ),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: AppDimensions.spacingLg),
                      const LanguageHeader(),
                      SizedBox(height: AppDimensions.spacingSection),
                      _buildHeading(l10n),
                      SizedBox(height: AppDimensions.spacingXl),
                      const LanguageOptionsSection(),
                      const Spacer(),
                      SizedBox(height: AppDimensions.spacingLg),
                      _buildContinueButton(context, l10n),
                      SizedBox(height: AppDimensions.spacingXl),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.chooseYourLanguage, style: AppTextStyles.headlineLarge),
        SizedBox(height: AppDimensions.spacingXs),
        Text(
          l10n.chooseLanguageSubtitle,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton(BuildContext context, AppLocalizations l10n) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final cubit = context.read<LanguageCubit>();

        return AppPrimaryButton(
          text: l10n.next,
          isLoading: state is LanguageLoading,
          onPressed: () async {
            await cubit.changeLanguage(cubit.currentLanguageCode);
            if (context.mounted && cubit.state is LanguageChanged) {
              context.go(Routes.login);
            }
          },
        );
      },
    );
  }
}
