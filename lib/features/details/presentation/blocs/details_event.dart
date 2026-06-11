part of 'details_bloc.dart';

abstract class DetailsEvent extends Equatable {
  const DetailsEvent();

  @override
  List<Object> get props => [];
}

class LoadProductDetailsEvent extends DetailsEvent {}

class SelectProductSizeEvent extends DetailsEvent {
  final String size;
  const SelectProductSizeEvent(this.size);
  @override
  List<Object> get props => [size];
}
