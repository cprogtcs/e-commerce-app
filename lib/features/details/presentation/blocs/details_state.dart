part of 'details_bloc.dart';

abstract class DetailsState extends Equatable {
  const DetailsState();

  @override
  List<Object> get props => [];
}

class DetailsInitial extends DetailsState {}

class DetailsLoading extends DetailsState {}

class DetailsLoaded extends DetailsState {
  final String selectedSize;
  const DetailsLoaded({this.selectedSize = ''});

  DetailsLoaded copyWith({String? selectedSize}) {
    return DetailsLoaded(selectedSize: selectedSize ?? this.selectedSize);
  }

  @override
  List<Object> get props => [selectedSize];
}

class DetailsFailure extends DetailsState {
  final String message;
  const DetailsFailure({required this.message});

  @override
  List<Object> get props => [message];
}
