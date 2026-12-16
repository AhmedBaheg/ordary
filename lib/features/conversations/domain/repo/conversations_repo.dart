import '../entities/conversation_entity.dart';

/// Contract for loading user conversation threads.
abstract interface class ConversationsRepo {
  Future<List<ConversationEntity>> getConversations();
}
