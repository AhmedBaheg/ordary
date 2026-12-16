import 'package:flutter/foundation.dart';

/// Immutable entity describing the user's referral program info.
@immutable
class ReferralEntity {
  const ReferralEntity({
    required this.referralCode,
    required this.rewardAmount,
  });

  final String referralCode;
  final int rewardAmount;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralEntity &&
        other.referralCode == referralCode &&
        other.rewardAmount == rewardAmount;
  }

  @override
  int get hashCode => Object.hash(referralCode, rewardAmount);
}
