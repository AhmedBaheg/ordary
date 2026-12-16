import 'package:flutter/foundation.dart';

import '../../domain/entities/referral_entity.dart';

enum ReferralStatus { initial, loading, loaded, failure }

/// State managed by [ReferralBloc].
@immutable
final class ReferralState {
  const ReferralState({this.status = ReferralStatus.initial, this.info});

  final ReferralStatus status;
  final ReferralEntity? info;

  ReferralState copyWith({ReferralStatus? status, ReferralEntity? info}) {
    return ReferralState(
      status: status ?? this.status,
      info: info ?? this.info,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ReferralState &&
        other.status == status &&
        other.info == info;
  }

  @override
  int get hashCode => Object.hash(status, info);
}
