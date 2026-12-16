import 'package:flutter/foundation.dart';

/// Base event for [ConversationsBloc].
@immutable
sealed class ConversationsEvent {
  const ConversationsEvent();
}

/// Loads conversation threads from [GetConversationsUseCase].
final class LoadConversations extends ConversationsEvent {
  const LoadConversations();
}

/// Filters visible conversation threads by search query.
final class SearchConversationsChanged extends ConversationsEvent {
  const SearchConversationsChanged(this.query);

  final String query;
}

/// Marks a tapped conversation thread as read.
final class MarkConversationRead extends ConversationsEvent {
  const MarkConversationRead(this.id);

  final String id;
}
