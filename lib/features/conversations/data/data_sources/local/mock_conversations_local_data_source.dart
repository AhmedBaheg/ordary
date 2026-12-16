import '../../models/conversation_model.dart';

/// Mock local data source supplying conversation threads matching Figma JSON.
abstract interface class MockConversationsLocalDataSource {
  Future<List<ConversationModel>> getConversations();
}

/// Default mock implementation for KOTTY conversations list screen.
class MockConversationsLocalDataSourceImpl
    implements MockConversationsLocalDataSource {
  const MockConversationsLocalDataSourceImpl();

  @override
  Future<List<ConversationModel>> getConversations() async {
    return const [
      ConversationModel(
        id: 'conv_store_bm',
        nameAr: 'متجر بي إم',
        nameEn: 'BM Store',
        roleAr: 'البائع',
        roleEn: 'Seller',
        timestamp: '18 Aug 2026 • 12:50 PM',
        unreadCount: 0,
      ),
      ConversationModel(
        id: 'conv_driver_mohamed',
        nameAr: 'Mohamed',
        nameEn: 'Mohamed',
        roleAr: 'مندوب التوصيل',
        roleEn: 'Delivery Driver',
        timestamp: '17 Aug 2026 • 11:37 AM',
        unreadCount: 1,
      ),
    ];
  }
}
