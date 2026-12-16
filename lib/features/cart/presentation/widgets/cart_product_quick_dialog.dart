import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/assets/app_assets.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../manager/cart_quantity_cubit.dart';
import 'cart_modal_bottom_bar.dart';
import 'cart_modal_product_header.dart';

/// Product quick-view modal matching KOTTY_product_details 1 with Cubit qty.
class CartProductQuickDialog extends StatefulWidget {
  const CartProductQuickDialog({
    super.key,
    required this.itemIndex,
    required this.title,
    required this.unitPrice,
  });

  final int itemIndex;
  final String title;
  final int unitPrice;

  static Future<void> show(
    BuildContext context, {
    required int itemIndex,
    required String title,
    required int unitPrice,
  }) {
    final cubit = context.read<CartQuantityCubit>();
    return showDialog<void>(
      context: context,
      barrierColor: AppColors.modalBarrier,
      builder: (_) => BlocProvider.value(
        value: cubit,
        child: CartProductQuickDialog(
          itemIndex: itemIndex,
          title: title,
          unitPrice: unitPrice,
        ),
      ),
    );
  }

  @override
  State<CartProductQuickDialog> createState() => _CartProductQuickDialogState();
}

class _CartProductQuickDialogState extends State<CartProductQuickDialog> {
  bool _isFavorite = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dialogHeight = MediaQuery.sizeOf(context).height * 0.82;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.spacingMd,
        vertical: AppDimensions.spacingLg,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusSheet),
      ),
      child: SizedBox(
        height: dialogHeight,
        child: Padding(
          padding: EdgeInsets.all(AppDimensions.cardPaddingHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.topStart,
                child: Semantics(
                  button: true,
                  label: l10n.cartCloseLabel,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(context).pop(),
                    child: Padding(
                      padding: EdgeInsets.all(AppDimensions.spacingXxs),
                      child: SvgPicture.asset(
                        AppAssets.closeIcon,
                        width: 12.r,
                        height: 12.r,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CartModalProductHeader(
                        title: widget.title,
                        unitPrice: widget.unitPrice,
                        isFavorite: _isFavorite,
                        onFavoriteTap: () =>
                            setState(() => _isFavorite = !_isFavorite),
                      ),
                      SizedBox(height: AppDimensions.spacingLg),
                      Text(
                        l10n.cartDescriptionLabel,
                        style: AppTextStyles.homeStoreTitle,
                      ),
                      SizedBox(height: AppDimensions.spacingXs),
                      Text(
                        l10n.cartDescriptionBody,
                        style: AppTextStyles.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              CartModalBottomBar(
                itemIndex: widget.itemIndex,
                unitPrice: widget.unitPrice,
                onConfirmTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
