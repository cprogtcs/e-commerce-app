import 'package:ecommerce_app/core/util/app_enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'add_review_event.dart';
part 'add_review_state.dart';

@lazySingleton
class AddReviewBloc extends Bloc<AddReviewEvent, AddReviewState> {
  AddReviewBloc() : super(const AddReviewState()) {
    on<SubmitReviewEvent>(_onSubmitReview);
  }

  Future<void> _onSubmitReview(
    SubmitReviewEvent event,
    Emitter<AddReviewState> emit,
  ) async => await _mapSubmitReviewToState(event, emit);

  Future<void> _mapSubmitReviewToState(
    SubmitReviewEvent event,
    Emitter<AddReviewState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));

    // Mocking API call as per rules (Presentation layer only)
    await Future.delayed(const Duration(seconds: 2));

    emit(state.copyWith(status: BaseStatus.success));
  }
}
