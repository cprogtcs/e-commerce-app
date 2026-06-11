part of 'new_password_bloc.dart';

class NewPasswordState extends Equatable {
  final String password;
  final String confirmPassword;
  final PasswordStrength passwordStrength;
  final Color passwordColor;
  final bool isLoading;
  final String? errorMessage;
  final bool isSuccess;

  const NewPasswordState({
    this.password = '',
    this.confirmPassword = '',
    this.passwordStrength = PasswordStrength.none,
    this.passwordColor = Colors.red,
    this.isLoading = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  NewPasswordState copyWith({
    String? password,
    String? confirmPassword,
    PasswordStrength? passwordStrength,
    Color? passwordColor,
    bool? isLoading,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return NewPasswordState(
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      passwordStrength: passwordStrength ?? this.passwordStrength,
      passwordColor: passwordColor ?? this.passwordColor,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
        password,
        confirmPassword,
        passwordStrength,
        passwordColor,
        isLoading,
        errorMessage,
        isSuccess,
      ];
}
