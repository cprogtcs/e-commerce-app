part of 'add_review_bloc.dart';

class AddReviewState extends Equatable {
  final BaseStatus status;
  final String? errorMessage;
  final double rating;

  const AddReviewState({
    this.status = BaseStatus.initial,
    this.errorMessage,
    this.rating = 3.0,
  });

  AddReviewState copyWith({
    BaseStatus? status,
    String? errorMessage,
    double? rating,
  }) {
    return AddReviewState(
      status: status ?? this.status,
      errorMessage: errorMessage,
      rating: rating ?? this.rating,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, rating];
}
