import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/rewards_entity.dart';
import '../../domain/use_cases/rewards_use_cases.dart';
import 'rewards_event.dart';
import 'rewards_state.dart';

/// Manages Points, Wallet balance/filtering, and Coupons state cleanly.
class RewardsBloc extends Bloc<RewardsEvent, RewardsState> {
  RewardsBloc({
    required this._getOverviewUseCase,
    required this._convertPointsUseCase,
    required this._applyCouponUseCase,
  }) : super(const RewardsState()) {
    on<LoadRewardsOverview>(_onLoad);
    on<ConvertPointsRequested>(_onConvert);
    on<SelectWalletFilter>(
      (e, emit) => emit(state.copyWith(walletFilter: e.filter)),
    );
    on<ApplyCouponRequested>(_onApplyCoupon);
    on<ClearRewardsFeedback>(
      (e, emit) => emit(state.copyWith(feedback: RewardsFeedback.none)),
    );
  }

  final GetRewardsOverviewUseCase _getOverviewUseCase;
  final ConvertPointsUseCase _convertPointsUseCase;
  final ApplyRewardCouponUseCase _applyCouponUseCase;

  Future<void> _onLoad(
    LoadRewardsOverview event,
    Emitter<RewardsState> emit,
  ) async {
    final result = await _getOverviewUseCase();
    if (result is Success<RewardsOverviewEntity>) {
      final data = result.data;
      emit(
        state.copyWith(
          points: data.points,
          pointHistory: data.pointHistory,
          walletBalance: data.walletBalance,
          walletTransactions: data.walletTransactions,
          coupons: data.coupons,
        ),
      );
    }
  }

  Future<void> _onConvert(
    ConvertPointsRequested event,
    Emitter<RewardsState> emit,
  ) async {
    if (state.points <= 0) {
      emit(state.copyWith(feedback: RewardsFeedback.pointsEmpty));
      return;
    }
    final result = await _convertPointsUseCase(state.points);
    if (result is Success<int>) {
      final credited = result.data;
      final tx = WalletTransactionEntity(
        id: 'tx_${state.walletTransactions.length + 1}',
        titleAr: 'تحويل نقاط فورية',
        titleEn: 'Instant Points Conversion',
        amount: credited,
        dateTime: '20 Sep 2026 • 08:30 PM',
      );
      emit(
        state.copyWith(
          points: 0,
          walletBalance: state.walletBalance + credited,
          walletTransactions: [tx, ...state.walletTransactions],
          feedback: RewardsFeedback.pointsConverted,
        ),
      );
    }
  }

  Future<void> _onApplyCoupon(
    ApplyCouponRequested event,
    Emitter<RewardsState> emit,
  ) async {
    final code = event.code.trim().toUpperCase();
    if (code.isEmpty) {
      emit(state.copyWith(feedback: RewardsFeedback.couponInvalid));
      return;
    }
    final result = await _applyCouponUseCase(code);
    if (result is Success<bool> && result.data) {
      emit(
        state.copyWith(
          appliedCouponCode: code,
          feedback: RewardsFeedback.couponApplied,
        ),
      );
    } else {
      emit(state.copyWith(feedback: RewardsFeedback.couponInvalid));
    }
  }
}
