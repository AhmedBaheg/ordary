import '../entities/conversation_entity.dart';
import '../repo/conversations_repo.dart';

/// Fetches active conversation threads from [ConversationsRepo].
class GetConversationsUseCase {
  const GetConversationsUseCase(this._repo);

  final ConversationsRepo _repo;

  Future<List<ConversationEntity>> call() => _repo.getConversations();
}
