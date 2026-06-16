import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/util/app_enums.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(const PaymentState()) {
    on<SaveCardPressed>((event, emit) async {
      emit(state.copyWith(status: BaseStatus.loading));
      try {
        // Simulate API call
        await Future.delayed(const Duration(seconds: 2));
        emit(state.copyWith(status: BaseStatus.success));
      } catch (e) {
        emit(state.copyWith(status: BaseStatus.error, errorMessage: e.toString()));
      }
    });
  }
}
