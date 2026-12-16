import 'package:flutter/foundation.dart';

import '../../domain/entities/conversation_entity.dart';

enum ConversationsStatus { initial, loading, loaded, failure }

/// State managed by [ConversationsBloc].
@immutable
final class ConversationsState {
  const ConversationsState({
    this.status = ConversationsStatus.initial,
    this.conversations = const [],
    this.searchQuery = '',
  });

  final ConversationsStatus status;
  final List<ConversationEntity> conversations;
  final String searchQuery;

  List<ConversationEntity> get filteredConversations {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return conversations;
    return conversations
        .where(
          (c) =>
              c.nameAr.toLowerCase().contains(q) ||
              c.nameEn.toLowerCase().contains(q) ||
              c.roleAr.toLowerCase().contains(q) ||
              c.roleEn.toLowerCase().contains(q),
        )
        .toList();
  }

  ConversationsState copyWith({
    ConversationsStatus? status,
    List<ConversationEntity>? conversations,
    String? searchQuery,
  }) {
    return ConversationsState(
      status: status ?? this.status,
      conversations: conversations ?? this.conversations,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConversationsState &&
        other.status == status &&
        listEquals(other.conversations, conversations) &&
        other.searchQuery == searchQuery;
  }

  @override
  int get hashCode =>
      Object.hash(status, Object.hashAll(conversations), searchQuery);
}
