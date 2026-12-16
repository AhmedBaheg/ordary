import 'package:flutter/foundation.dart';

/// Immutable entity representing a chat thread in [ConversationsView].
@immutable
class ConversationEntity {
  const ConversationEntity({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.roleAr,
    required this.roleEn,
    required this.timestamp,
    required this.unreadCount,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String roleAr;
  final String roleEn;
  final String timestamp;
  final int unreadCount;

  String localizedName(String languageCode) =>
      languageCode == 'ar' ? nameAr : nameEn;

  String localizedRole(String languageCode) =>
      languageCode == 'ar' ? roleAr : roleEn;

  ConversationEntity copyWith({int? unreadCount}) {
    return ConversationEntity(
      id: id,
      nameAr: nameAr,
      nameEn: nameEn,
      roleAr: roleAr,
      roleEn: roleEn,
      timestamp: timestamp,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConversationEntity &&
        other.id == id &&
        other.nameAr == nameAr &&
        other.nameEn == nameEn &&
        other.roleAr == roleAr &&
        other.roleEn == roleEn &&
        other.timestamp == timestamp &&
        other.unreadCount == unreadCount;
  }

  @override
  int get hashCode =>
      Object.hash(id, nameAr, nameEn, roleAr, roleEn, timestamp, unreadCount);
}
