import 'dart:async';
import 'package:ecommerce_app/core/util/app_enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/strings/failuers.dart';
import '../../../../core/error/strings/failures.dart';

part 'verification_code_event.dart';
part 'verification_code_state.dart';

@lazySingleton
class VerificationCodeBloc extends Bloc<VerificationCodeEvent, VerificationCodeState> {
  Timer? _timer;

  VerificationCodeBloc() : super(const VerificationCodeState()) {
    _startTimer();

    on<VerificationCodeChanged>((event, emit) => emit(state.copyWith(code: event.code)));

    on<VerificationCodeSubmitted>(_onSubmitted);

    on<VerificationCodeResendRequested>(_onResendRequested);

    on<_VerificationTimerTicked>((event, emit) {
      if (event.seconds > 0) {
        emit(state.copyWith(timerSeconds: event.seconds));
      } else {
        emit(state.copyWith(timerSeconds: 0, canResend: true));
        _timer?.cancel();
      }
    });
  }

  Future<void> _onSubmitted(
    VerificationCodeSubmitted event,
    Emitter<VerificationCodeState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));
    // Mocking submission
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(status: BaseStatus.success));
  }

  Future<void> _onResendRequested(
    VerificationCodeResendRequested event,
    Emitter<VerificationCodeState> emit,
  ) async {
    if (state.canResend) {
      emit(state.copyWith(timerSeconds: 20, canResend: false, status: BaseStatus.resendSuccess));
      _startTimer();
      // Mocking resend
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      add(_VerificationTimerTicked(20 - timer.tick));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error, Please try again later.";
    }
  }
}

class _VerificationTimerTicked extends VerificationCodeEvent {
  final int seconds;
  const _VerificationTimerTicked(this.seconds);
  @override
  List<Object> get props => [seconds];
}
