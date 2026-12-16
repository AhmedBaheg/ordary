import '../../domain/entities/conversation_entity.dart';
import '../../domain/repo/conversations_repo.dart';
import '../data_sources/local/mock_conversations_local_data_source.dart';

/// Repository bridging [MockConversationsLocalDataSource] to domain contract.
class ConversationsRepoImpl implements ConversationsRepo {
  const ConversationsRepoImpl(this._localDataSource);

  final MockConversationsLocalDataSource _localDataSource;

  @override
  Future<List<ConversationEntity>> getConversations() =>
      _localDataSource.getConversations();
}
