part of 'verification_code_bloc.dart';

abstract class VerificationCodeEvent extends Equatable {
  const VerificationCodeEvent();

  @override
  List<Object> get props => [];
}

class VerificationCodeChanged extends VerificationCodeEvent {
  final String code;
  const VerificationCodeChanged(this.code);
  @override
  List<Object> get props => [code];
}

class VerificationCodeSubmitted extends VerificationCodeEvent {}

class VerificationCodeResendRequested extends VerificationCodeEvent {}
