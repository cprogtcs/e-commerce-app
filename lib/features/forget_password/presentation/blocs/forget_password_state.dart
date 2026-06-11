part of 'forget_password_bloc.dart';

class ForgetPasswordState extends Equatable {
  final String email;
  final BaseStatus status;
  final String? errorMessage;

  const ForgetPasswordState({
    this.email = '',
    this.status = BaseStatus.initial,
    this.errorMessage,
  });

  ForgetPasswordState copyWith({
    String? email,
    BaseStatus? status,
    String? errorMessage,
  }) {
    return ForgetPasswordState(
      email: email ?? this.email,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [email, status, errorMessage];
}
