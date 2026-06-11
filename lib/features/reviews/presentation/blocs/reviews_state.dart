part of 'reviews_bloc.dart';

abstract class ReviewsState extends Equatable {
  const ReviewsState();

  @override
  List<Object> get props => [];
}

class ReviewsInitial extends ReviewsState {}

class ReviewsLoading extends ReviewsState {}

class ReviewsLoaded extends ReviewsState {
  final List<dynamic> reviews; // Replace dynamic with Review entity when domain is ready
  const ReviewsLoaded({required this.reviews});

  @override
  List<Object> get props => [reviews];
}

class ReviewsFailure extends ReviewsState {
  final String message;
  const ReviewsFailure({required this.message});

  @override
  List<Object> get props => [message];
}
