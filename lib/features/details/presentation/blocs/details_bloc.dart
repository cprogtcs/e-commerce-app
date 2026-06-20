import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'details_event.dart';
part 'details_state.dart';

@lazySingleton
class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  DetailsBloc() : super(DetailsInitial()) {
    on<LoadProductDetailsEvent>((event, emit) async {
      emit(DetailsLoading());
      // Mock loading product details
      await Future.delayed(const Duration(seconds: 1));
      emit(const DetailsLoaded(selectedSize: 'S'));
    });

    on<SelectProductSizeEvent>((event, emit) {
      if (state is DetailsLoaded) {
        emit((state as DetailsLoaded).copyWith(selectedSize: event.size));
      }
    });
  }
}
