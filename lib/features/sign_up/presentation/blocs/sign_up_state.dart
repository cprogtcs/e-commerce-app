part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  final String username;
  final String password;
  final String email;
  final bool isRememberMe;
  final PasswordStrength passwordStrength;
  final Color passwordColor;
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  const SignUpState({
    this.username = '',
    this.password = '',
    this.email = '',
    this.isRememberMe = false,
    this.passwordStrength = PasswordStrength.none,
    this.passwordColor = Colors.red,
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  SignUpState copyWith({
    String? username,
    String? password,
    String? email,
    bool? isRememberMe,
    PasswordStrength? passwordStrength,
    Color? passwordColor,
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return SignUpState(
      username: username ?? this.username,
      password: password ?? this.password,
      email: email ?? this.email,
      isRememberMe: isRememberMe ?? this.isRememberMe,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      passwordColor: passwordColor ?? this.passwordColor,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
        username,
        password,
        email,
        isRememberMe,
        passwordStrength,
        passwordColor,
        isLoading,
        errorMessage,
        isSuccess,
      ];
}
