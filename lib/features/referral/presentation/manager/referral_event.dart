import 'package:flutter/foundation.dart';

/// Base event for [ReferralBloc].
@immutable
sealed class ReferralEvent {
  const ReferralEvent();
}

/// Loads referral program info and user code.
final class LoadReferralInfo extends ReferralEvent {
  const LoadReferralInfo();
}
