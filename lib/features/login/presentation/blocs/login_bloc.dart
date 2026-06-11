import 'package:ecommerce_app/core/util/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/strings/failuers.dart';
import '../../../../core/error/strings/failures.dart';
import '../../../../core/theme/app_colors.dart';

part 'login_event.dart';
part 'login_state.dart';

@lazySingleton
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginUsernameChanged>((event, emit) => emit(state.copyWith(username: event.username)));

    on<LoginPasswordChanged>((event, emit) {
      final strength = _checkPasswordStrength(event.password);
      final color = _getPasswordColor(strength);
      emit(state.copyWith(
        password: event.password,
        passwordStrength: strength,
        passwordColor: color,
      ));
    });

    on<LoginToggleRememberMe>((event, emit) => emit(state.copyWith(isRememberMe: !state.isRememberMe)));

    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));
    
    // Mocking login process
    await Future.delayed(const Duration(seconds: 2));
    
    emit(state.copyWith(status: BaseStatus.success));
  }

  PasswordStrength _checkPasswordStrength(String password) {
    if (password.isEmpty) return PasswordStrength.none;
    if (password.length < 6) return PasswordStrength.weak;
    if (password.length < 10) return PasswordStrength.normal;
    return PasswordStrength.strong;
  }

  Color _getPasswordColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return AppColors.red;
      case PasswordStrength.normal:
        return AppColors.yellow;
      case PasswordStrength.strong:
        return AppColors.green;
      case PasswordStrength.none:
      default:
        return AppColors.red;
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;
      case OfflineFailure:
        return OFFLINE_FAILURE_MESSAGE;
      default:
        return "Unexpected Error, Please try again later.";
    }
  }
}
