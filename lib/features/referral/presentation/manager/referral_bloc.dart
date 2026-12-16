import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_referral_info_use_case.dart';
import 'referral_event.dart';
import 'referral_state.dart';

/// Manages referral data state via [GetReferralInfoUseCase].
class ReferralBloc extends Bloc<ReferralEvent, ReferralState> {
  ReferralBloc(this._getReferralInfoUseCase) : super(const ReferralState()) {
    on<LoadReferralInfo>(_onLoad);
  }

  final GetReferralInfoUseCase _getReferralInfoUseCase;

  Future<void> _onLoad(
    LoadReferralInfo event,
    Emitter<ReferralState> emit,
  ) async {
    emit(state.copyWith(status: ReferralStatus.loading));
    try {
      final info = await _getReferralInfoUseCase();
      emit(state.copyWith(status: ReferralStatus.loaded, info: info));
    } catch (_) {
      emit(state.copyWith(status: ReferralStatus.failure));
    }
  }
}
