import '../../domain/entities/conversation_entity.dart';

/// DTO mapping mock conversation entries to [ConversationEntity].
class ConversationModel extends ConversationEntity {
  const ConversationModel({
    required super.id,
    required super.nameAr,
    required super.nameEn,
    required super.roleAr,
    required super.roleEn,
    required super.timestamp,
    required super.unreadCount,
  });
}
