part of 'login_bloc.dart';

enum PasswordStrength { weak, normal, strong, none }

class LoginState extends Equatable {
  final String username;
  final String password;
  final bool isRememberMe;
  final PasswordStrength passwordStrength;
  final Color passwordColor;
  final BaseStatus status;
  final String? errorMessage;

  const LoginState({
    this.username = '',
    this.password = '',
    this.isRememberMe = false,
    this.passwordStrength = PasswordStrength.none,
    this.passwordColor = Colors.red,
    this.status = BaseStatus.initial,
    this.errorMessage,
  });

  LoginState copyWith({
    String? username,
    String? password,
    bool? isRememberMe,
    PasswordStrength? passwordStrength,
    Color? passwordColor,
    BaseStatus? status,
    String? errorMessage,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      isRememberMe: isRememberMe ?? this.isRememberMe,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      passwordColor: passwordColor ?? this.passwordColor,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        username,
        password,
        isRememberMe,
        passwordStrength,
        passwordColor,
        status,
        errorMessage,
      ];
}
