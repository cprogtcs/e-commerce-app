part of 'product_details_bloc.dart';

class ProductDetailsState extends Equatable {
  final BaseStatus status;
  final List<String> images;
  final int selectedImageIndex;
  final String selectedSize;
  final int price;
  final String? errorMessage;

  const ProductDetailsState({
    this.status = BaseStatus.initial,
    this.images = const [],
    this.selectedImageIndex = 0,
    this.selectedSize = 'M',
    this.price = 0,
    this.errorMessage,
  });

  /// The gallery image currently shown in the header (empty before load).
  String get selectedImage =>
      images.isEmpty ? '' : images[selectedImageIndex];

  ProductDetailsState copyWith({
    BaseStatus? status,
    List<String>? images,
    int? selectedImageIndex,
    String? selectedSize,
    int? price,
    String? errorMessage,
  }) =>
      ProductDetailsState(
        status: status ?? this.status,
        images: images ?? this.images,
        selectedImageIndex: selectedImageIndex ?? this.selectedImageIndex,
        selectedSize: selectedSize ?? this.selectedSize,
        price: price ?? this.price,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props =>
      [status, images, selectedImageIndex, selectedSize, price, errorMessage];
}
