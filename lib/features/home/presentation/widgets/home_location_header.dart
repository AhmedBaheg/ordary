import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../onboarding/presentation/manager/location_bloc.dart';

/// Displays the active delivery address header at the top of the Home screen.
class HomeLocationHeader extends StatelessWidget {
  const HomeLocationHeader({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppAssets.locationIcon,
            width: 18.w,
            height: 22.h,
            colorFilter: const ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: AppDimensions.spacingTiny),
          Flexible(
            child: BlocBuilder<LocationBloc, LocationState>(
              builder: (context, state) {
                final savedAddress = state.location.address.trim();
                final address = savedAddress.isNotEmpty
                    ? savedAddress
                    : l10n.homeDefaultAddress;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.homeYourLocation, style: AppTextStyles.bodySmall),
                    Text(
                      address,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.homeStoreTitle,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
