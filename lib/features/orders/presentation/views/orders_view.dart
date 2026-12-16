import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../manager/orders_bloc.dart';
import '../manager/orders_event.dart';
import '../manager/orders_state.dart';
import '../widgets/order_card.dart';
import '../widgets/order_details_sheet.dart';
import '../widgets/orders_segmented_tabs.dart';

/// Orders screen displaying Current, Completed, and Cancelled order cards.
class OrdersView extends StatelessWidget {
  const OrdersView({super.key, this.onBackTap});

  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) {
            return Column(
              children: [
                AppPageHeader(
                  title: l10n.ordersTitle,
                  onBackTap:
                      onBackTap ??
                      () => context.canPop()
                          ? context.pop()
                          : context.go(Routes.home),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppDimensions.homePaddingHorizontal,
                    AppDimensions.spacingMd,
                    AppDimensions.homePaddingHorizontal,
                    AppDimensions.spacingMd,
                  ),
                  child: OrdersSegmentedTabs(
                    selectedTab: state.selectedTab,
                    onTabSelected: (tab) =>
                        context.read<OrdersBloc>().add(SelectOrdersTab(tab)),
                  ),
                ),
                Expanded(child: _buildOrdersList(context, l10n, state)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildOrdersList(
    BuildContext context,
    AppLocalizations l10n,
    OrdersState state,
  ) {
    final items = state.filteredOrders;
    if (items.isEmpty) {
      return Center(
        child: Text(l10n.ordersEmptyMessage, style: AppTextStyles.bodySmall),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.homePaddingHorizontal,
        0,
        AppDimensions.homePaddingHorizontal,
        AppDimensions.spacingLg,
      ),
      itemCount: items.length,
      separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spacingSm),
      itemBuilder: (context, index) {
        final order = items[index];
        return OrderCard(
          order: order,
          onViewDetails: () => OrderDetailsSheet.show(context, order),
        );
      },
    );
  }
}
