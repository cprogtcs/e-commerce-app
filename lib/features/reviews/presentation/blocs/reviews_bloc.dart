import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'reviews_event.dart';
part 'reviews_state.dart';

@lazySingleton
class ReviewsBloc extends Bloc<ReviewsEvent, ReviewsState> {
  ReviewsBloc() : super(ReviewsInitial()) {
    on<GetReviewsEvent>((event, emit) async {
      emit(ReviewsLoading());
      
      // Mocking data fetch
      await Future.delayed(const Duration(seconds: 1));
      
      emit(const ReviewsLoaded(reviews: []));
    });
  }
}
