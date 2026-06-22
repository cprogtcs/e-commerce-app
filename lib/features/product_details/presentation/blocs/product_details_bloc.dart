import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/util/app_enums.dart';

part 'product_details_event.dart';
part 'product_details_state.dart';

/// UI-facing logic for the black-tee product details screen.
///
/// Holds the product gallery, the currently selected gallery image, the
/// selected size and the price. Registered as a factory (`@injectable`) so each
/// navigation gets a fresh instance that the owning `BlocProvider` can safely
/// close on pop.
@injectable
class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  static const List<String> _images = [
    'assets/black_tee_front.png',
    'assets/black_tee_label.png',
    'assets/black_tee_side.png',
    'assets/black_tee_back.png',
  ];

  static const int _price = 55;
  static const String _defaultSize = 'M';

  ProductDetailsBloc() : super(const ProductDetailsState()) {
    on<LoadProductDetailsEvent>(_onLoad);
    on<SelectProductImageEvent>(_onSelectImage);
    on<SelectProductSizeEvent>(_onSelectSize);
  }

  Future<void> _onLoad(
    LoadProductDetailsEvent event,
    Emitter<ProductDetailsState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));
    // Mock data fetch (UI / Presentation only — no backend access here).
    await Future.delayed(const Duration(milliseconds: 600));
    emit(
      state.copyWith(
        status: BaseStatus.success,
        images: _images,
        price: _price,
        selectedImageIndex: 0,
        selectedSize: _defaultSize,
      ),
    );
  }

  void _onSelectImage(
    SelectProductImageEvent event,
    Emitter<ProductDetailsState> emit,
  ) =>
      emit(state.copyWith(selectedImageIndex: event.index));

  void _onSelectSize(
    SelectProductSizeEvent event,
    Emitter<ProductDetailsState> emit,
  ) =>
      emit(state.copyWith(selectedSize: event.size));
}
