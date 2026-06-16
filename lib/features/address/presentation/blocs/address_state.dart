part of 'address_bloc.dart';

class AddressState extends Equatable {
  final BaseStatus status;
  final String? errorMessage;

  const AddressState({
    this.status = BaseStatus.initial,
    this.errorMessage,
  });

  AddressState copyWith({
    BaseStatus? status,
    String? errorMessage,
  }) {
    return AddressState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
