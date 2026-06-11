part of 'add_review_bloc.dart';

abstract class AddReviewEvent extends Equatable {
  const AddReviewEvent();

  @override
  List<Object> get props => [];
}

class SubmitReviewEvent extends AddReviewEvent {
  final String name;
  final String experience;
  final double rating;

  const SubmitReviewEvent({
    required this.name,
    required this.experience,
    required this.rating,
  });

  @override
  List<Object> get props => [name, experience, rating];
}
