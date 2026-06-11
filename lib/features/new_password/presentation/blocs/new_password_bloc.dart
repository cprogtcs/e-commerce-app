import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/features/login/presentation/blocs/login_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/strings/failuers.dart';
import '../../../../core/error/strings/failures.dart';
import '../../../../core/theme/app_colors.dart';

part 'new_password_event.dart';
part 'new_password_state.dart';

@lazySingleton
class NewPasswordBloc extends Bloc<NewPasswordEvent, NewPasswordState> {
  NewPasswordBloc() : super(const NewPasswordState()) {
    on<NewPasswordChanged>((event, emit) {
      final strength = _checkPasswordStrength(event.password);
      final color = _getPasswordColor(strength);
      emit(state.copyWith(
        password: event.password,
        passwordStrength: strength,
        passwordColor: color,
      ));
    });

    on<NewPasswordConfirmChanged>((event, emit) {
      emit(state.copyWith(confirmPassword: event.confirmPassword));
    });

    on<NewPasswordSubmitted>((event, emit) async {
      if (state.password != state.confirmPassword) {
        emit(state.copyWith(errorMessage: "Passwords do not match"));
        return;
      }
      
      emit(state.copyWith(isLoading: true, errorMessage: null));
      // Mocking submission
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
