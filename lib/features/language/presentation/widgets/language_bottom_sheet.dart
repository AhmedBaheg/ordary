import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../manager/language_cubit.dart';
import 'language_sheet_option.dart';

/// Modal bottom sheet triggered from Profile Menu to switch app language.
class LanguageBottomSheet extends StatefulWidget {
  const LanguageBottomSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    barrierColor: AppColors.modalBarrier,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDimensions.radiusSheet),
      ),
    ),
    builder: (_) => const LanguageBottomSheet(),
  );

  @override
  State<LanguageBottomSheet> createState() => _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends State<LanguageBottomSheet> {
  late String _selectedCode;

  @override
  void initState() {
    super.initState();
    _selectedCode = context.read<LanguageCubit>().currentLanguageCode;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padH = AppDimensions.homePaddingHorizontal;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          padH,
          AppDimensions.spacingMd,
          padH,
          AppDimensions.spacingLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.secondaryButton,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
              ),
              child: SizedBox(width: 48.w, height: 4.h),
            ),
            SizedBox(height: AppDimensions.spacingLg),
            Text(l10n.chooseYourLanguage, style: AppTextStyles.headlineMedium),
            SizedBox(height: 6.h),
            Text(l10n.languageSheetSubtitle, style: AppTextStyles.bodySmall),
            SizedBox(height: AppDimensions.spacingLg),
            _option(l10n.languageArabicLabel, AppAssets.flagEgIcon, 'ar'),
            SizedBox(height: AppDimensions.spacingSm),
            _option(l10n.languageEnglishLabel, AppAssets.flagUkIcon, 'en'),
            SizedBox(height: AppDimensions.spacingLg),
            AppPrimaryButton(
              text: l10n.languageUpdateAction,
              onPressed: _apply,
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(String label, String flag, String code) => LanguageSheetOption(
    label: label,
    flagAsset: flag,
    isSelected: _selectedCode == code,
    onTap: () => setState(() => _selectedCode = code),
  );

  Future<void> _apply() async {
    await context.read<LanguageCubit>().changeLanguage(_selectedCode);
    if (mounted) context.pop();
  }
}
