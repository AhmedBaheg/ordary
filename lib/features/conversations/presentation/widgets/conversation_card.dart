import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/conversation_entity.dart';

/// Single chat thread card inside [ConversationsView].
class ConversationCard extends StatelessWidget {
  const ConversationCard({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final ConversationEntity conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.localeName;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
      child: Container(
        constraints: BoxConstraints(minHeight: 104.h),
        padding: EdgeInsets.all(AppDimensions.spacingMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            _avatarCircle(l10n.conversationsPhotoLabel),
            SizedBox(width: AppDimensions.spacingSm),
            Expanded(child: _detailsColumn(l10n, lang)),
          ],
        ),
      ),
    );
  }

  Widget _avatarCircle(String label) => Container(
    width: AppDimensions.conversationsAvatarSize,
    height: AppDimensions.conversationsAvatarSize,
    decoration: const BoxDecoration(
      color: AppColors.secondaryLight,
      shape: BoxShape.circle,
    ),
    alignment: Alignment.center,
    child: Text(label, style: AppTextStyles.homeBannerCta),
  );

  Widget _detailsColumn(AppLocalizations l10n, String lang) {
    final unread = conversation.unreadCount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                conversation.localizedName(lang),
                style: AppTextStyles.homeStoreTitle,
              ),
            ),
            if (unread > 0)
              CircleAvatar(
                radius: AppDimensions.conversationsUnreadBadgeSize / 2,
                backgroundColor: AppColors.primary,
                child: Text('$unread', style: AppTextStyles.bannerLabel),
              ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(
          conversation.localizedRole(lang),
          style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
        ),
        SizedBox(height: 6.h),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Text(
            conversation.timestamp,
            textDirection: TextDirection.ltr,
            style: AppTextStyles.caption,
          ),
        ),
      ],
    );
  }
}
