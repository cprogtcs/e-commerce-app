import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/strings/failuers.dart';
import '../../../../core/error/strings/failures.dart';

part 'details_event.dart';
part 'details_state.dart';

@lazySingleton
class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  DetailsBloc() : super(DetailsInitial()) {
    on<LoadProductDetailsEvent>((event, emit) async {
      emit(DetailsLoading());
      // Mock loading product details
      await Future.delayed(const Duration(seconds: 1));
      emit(const DetailsLoaded(selectedSize: 'S'));
    });

    on<SelectProductSizeEvent>((event, emit) {
      if (state is DetailsLoaded) {
        emit((state as DetailsLoaded).copyWith(selectedSize: event.size));
      }
    });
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
