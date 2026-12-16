import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/errors/result.dart';
import '../../domain/entities/custom_order_entity.dart';
import '../../domain/use_cases/custom_order_use_cases.dart';
import 'custom_order_event.dart';
import 'custom_order_state.dart';

/// Manages tab navigation, destination selection, locations, & order submit.
class CustomOrderBloc extends Bloc<CustomOrderEvent, CustomOrderState> {
  CustomOrderBloc({
    required this._getDefaultsUseCase,
    required this._submitUseCase,
  }) : super(const CustomOrderState()) {
    on<LoadCustomOrderDefaults>(_onLoadDefaults);
    on<SelectCustomOrderTab>(
      (e, emit) => emit(state.copyWith(activeTab: e.tab)),
    );
    on<SelectCustomOrderDestination>(
      (e, emit) => emit(state.copyWith(destinationType: e.destinationType)),
    );
    on<UpdatePickupAddress>(
      (e, emit) => emit(state.copyWith(pickupAddress: e.address)),
    );
    on<UpdateDestinationAddress>(
      (e, emit) => emit(state.copyWith(destinationAddress: e.address)),
    );
    on<SubmitCustomOrderRequested>(_onSubmit);
    on<ResetCustomOrderFlow>(_onReset);
  }

  final GetCustomOrderDefaultsUseCase _getDefaultsUseCase;
  final SubmitCustomOrderUseCase _submitUseCase;

  void _onReset(ResetCustomOrderFlow event, Emitter<CustomOrderState> emit) {
    emit(
      state.copyWith(
        status: state.defaults != null
            ? CustomOrderStatus.loaded
            : CustomOrderStatus.initial,
        activeTab: CustomOrderTab.sender,
        destinationType: CustomOrderDestinationType.person,
        clearLocations: true,
      ),
    );
  }

  Future<void> _onLoadDefaults(
    LoadCustomOrderDefaults event,
    Emitter<CustomOrderState> emit,
  ) async {
    final result = await _getDefaultsUseCase();
    if (result is Success<CustomOrderDefaultsEntity>) {
      emit(
        state.copyWith(status: CustomOrderStatus.loaded, defaults: result.data),
      );
    }
  }

  Future<void> _onSubmit(
    SubmitCustomOrderRequested event,
    Emitter<CustomOrderState> emit,
  ) async {
    emit(state.copyWith(status: CustomOrderStatus.submitting));
    final result = await _submitUseCase(event.submission);
    emit(
      state.copyWith(
        status: result is Success<void>
            ? CustomOrderStatus.submitted
            : CustomOrderStatus.failure,
      ),
    );
  }
}
