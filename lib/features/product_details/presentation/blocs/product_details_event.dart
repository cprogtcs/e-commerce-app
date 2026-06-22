part of 'product_details_bloc.dart';

abstract class ProductDetailsEvent extends Equatable {
  const ProductDetailsEvent();

  @override
  List<Object> get props => [];
}

/// Loads the product (gallery, price, default selection).
class LoadProductDetailsEvent extends ProductDetailsEvent {
  const LoadProductDetailsEvent();
}

/// Selects which gallery image is shown in the large header.
class SelectProductImageEvent extends ProductDetailsEvent {
  final int index;
  const SelectProductImageEvent(this.index);

  @override
  List<Object> get props => [index];
}

/// Selects the active size chip.
class SelectProductSizeEvent extends ProductDetailsEvent {
  final String size;
  const SelectProductSizeEvent(this.size);

  @override
  List<Object> get props => [size];
}
