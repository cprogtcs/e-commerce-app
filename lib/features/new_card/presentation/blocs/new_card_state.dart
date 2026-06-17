part of 'new_card_bloc.dart';

class NewCardState extends Equatable {
  final BaseStatus status;
  final String? errorMessage;

  const NewCardState({
    this.status = BaseStatus.initial,
    this.errorMessage,
  });

  NewCardState copyWith({
    BaseStatus? status,
    String? errorMessage,
  }) {
    return NewCardState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
