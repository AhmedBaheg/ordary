import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_conversations_use_case.dart';
import 'conversations_event.dart';
import 'conversations_state.dart';

/// Manages chat list loading, search filtering, and unread count updates.
class ConversationsBloc extends Bloc<ConversationsEvent, ConversationsState> {
  ConversationsBloc(this._getConversationsUseCase)
    : super(const ConversationsState()) {
    on<LoadConversations>(_onLoad);
    on<SearchConversationsChanged>(_onSearchChanged);
    on<MarkConversationRead>(_onMarkRead);
  }

  final GetConversationsUseCase _getConversationsUseCase;

  Future<void> _onLoad(
    LoadConversations event,
    Emitter<ConversationsState> emit,
  ) async {
    emit(state.copyWith(status: ConversationsStatus.loading));
    try {
      final list = await _getConversationsUseCase();
      emit(
        state.copyWith(status: ConversationsStatus.loaded, conversations: list),
      );
    } catch (_) {
      emit(state.copyWith(status: ConversationsStatus.failure));
    }
  }

  void _onSearchChanged(
    SearchConversationsChanged event,
    Emitter<ConversationsState> emit,
  ) {
    emit(state.copyWith(searchQuery: event.query));
  }

  void _onMarkRead(
    MarkConversationRead event,
    Emitter<ConversationsState> emit,
  ) {
    final updated = state.conversations
        .map((c) => c.id == event.id ? c.copyWith(unreadCount: 0) : c)
        .toList();
    emit(state.copyWith(conversations: updated));
  }
}
