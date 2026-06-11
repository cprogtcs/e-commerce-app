part of 'new_password_bloc.dart';

abstract class NewPasswordEvent extends Equatable {
  const NewPasswordEvent();

  @override
  List<Object> get props => [];
}

class NewPasswordChanged extends NewPasswordEvent {
  final String password;
  const NewPasswordChanged(this.password);
  @override
  List<Object> get props => [password];
}

class NewPasswordConfirmChanged extends NewPasswordEvent {
  final String confirmPassword;
  const NewPasswordConfirmChanged(this.confirmPassword);
  @override
  List<Object> get props => [confirmPassword];
}

class NewPasswordSubmitted extends NewPasswordEvent {}
