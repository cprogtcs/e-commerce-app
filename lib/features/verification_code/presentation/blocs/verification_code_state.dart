part of 'verification_code_bloc.dart';

class VerificationCodeState extends Equatable {
  final String code;
  final int timerSeconds;
  final BaseStatus status;
  final String? errorMessage;
  final bool canResend;

  const VerificationCodeState({
    this.code = '',
    this.timerSeconds = 20,
    this.status = BaseStatus.initial,
    this.errorMessage,
    this.canResend = false,
  });

  VerificationCodeState copyWith({
    String? code,
    int? timerSeconds,
    BaseStatus? status,
    String? errorMessage,
    bool? canResend,
  }) =>
      VerificationCodeState(
        code: code ?? this.code,
        timerSeconds: timerSeconds ?? this.timerSeconds,
        status: status ?? this.status,
        errorMessage: errorMessage,
        canResend: canResend ?? this.canResend,
      );

  @override
  List<Object?> get props => [code, timerSeconds, status, errorMessage, canResend];
}
