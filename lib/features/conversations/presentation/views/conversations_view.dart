import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_page_header.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../manager/conversations_bloc.dart';
import '../manager/conversations_event.dart';
import '../manager/conversations_state.dart';
import '../widgets/conversation_card.dart';
import '../widgets/conversations_chat_cta.dart';

/// Conversations list ("قائمة المحادثات") screen backed by [ConversationsBloc].
class ConversationsView extends StatefulWidget {
  const ConversationsView({super.key});

  @override
  State<ConversationsView> createState() => _ConversationsViewState();
}

class _ConversationsViewState extends State<ConversationsView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bloc = context.read<ConversationsBloc>();
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            AppPageHeader(
              title: l10n.conversationsTitle,
              onBackTap: context.pop,
            ),
            Padding(
              padding: EdgeInsets.all(AppDimensions.homePaddingHorizontal),
              child: AppSearchBar(
                controller: _searchController,
                hintText: l10n.conversationsSearchHint,
                onChanged: (q) => bloc.add(SearchConversationsChanged(q)),
              ),
            ),
            Expanded(child: _buildList(l10n, bloc)),
            ConversationsChatCta(
              onPressed: () => _showFeedback(l10n.conversationsSupportStarted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(AppLocalizations l10n, ConversationsBloc bloc) {
    return BlocBuilder<ConversationsBloc, ConversationsState>(
      builder: (context, state) {
        final items = state.filteredConversations;
        if (items.isEmpty) {
          return Center(
            child: Text(
              l10n.conversationsEmptySearch,
              style: AppTextStyles.bodySmall,
            ),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.homePaddingHorizontal,
          ),
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: AppDimensions.spacingSm),
          itemBuilder: (_, index) {
            final item = items[index];
            return ConversationCard(
              conversation: item,
              onTap: () => bloc.add(MarkConversationRead(item.id)),
            );
          },
        );
      },
    );
  }
}
