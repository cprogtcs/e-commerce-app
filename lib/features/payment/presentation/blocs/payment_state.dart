part of 'payment_bloc.dart';

class PaymentState extends Equatable {
  final BaseStatus status;
  final String? errorMessage;

  const PaymentState({
    this.status = BaseStatus.initial,
    this.errorMessage,
  });

  PaymentState copyWith({
    BaseStatus? status,
    String? errorMessage,
  }) {
    return PaymentState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
