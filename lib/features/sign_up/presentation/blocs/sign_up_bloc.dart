import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/strings/failuers.dart';
import '../../../../core/error/strings/failures.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../login/presentation/blocs/login_bloc.dart'; // To reuse PasswordStrength enum if needed or redefine

part 'sign_up_event.dart';
part 'sign_up_state.dart';

@lazySingleton
class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc() : super(const SignUpState()) {
    on<SignUpUsernameChanged>((event, emit) {
      emit(state.copyWith(username: event.username));
    });

    on<SignUpPasswordChanged>((event, emit) {
      final strength = _checkPasswordStrength(event.password);
      final color = _getPasswordColor(strength);
      emit(state.copyWith(
        password: event.password,
        passwordStrength: strength,
        passwordColor: color,
      ));
    });

    on<SignUpEmailChanged>((event, emit) {
      emit(state.copyWith(email: event.email));
    });

    on<SignUpToggleRememberMe>((event, emit) {
      emit(state.copyWith(isRememberMe: !state.isRememberMe));
    });

    on<SignUpSubmitted>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: null));
      
      // Mocking sign up process
      await Future.delayed(const Duration(seconds: 2));
      
      emit(state.copyWith(isLoading: false, isSuccess: true));
    });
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
