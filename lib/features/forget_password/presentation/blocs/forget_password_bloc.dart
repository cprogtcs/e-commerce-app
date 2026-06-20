import 'package:ecommerce_app/core/util/app_enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

@lazySingleton
class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  ForgetPasswordBloc() : super(const ForgetPasswordState()) {
    on<ForgetPasswordEmailChanged>((event, emit) => emit(state.copyWith(email: event.email)));

    on<ForgetPasswordSubmitted>(_onForgetPasswordSubmitted);
  }

  Future<void> _onForgetPasswordSubmitted(
    ForgetPasswordSubmitted event,
    Emitter<ForgetPasswordState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));

    // Mocking process as per presentation-only rule
    await Future.delayed(const Duration(seconds: 2));

    emit(state.copyWith(status: BaseStatus.success));
  }
}
