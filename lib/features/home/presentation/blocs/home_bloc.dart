import 'package:ecommerce_app/core/util/app_enums.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/router/routs.dart';
import '../../../../generated/assets.dart';

part 'home_event.dart';
part 'home_state.dart';

@lazySingleton
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  static const List<Map<String, String>> _defaultProducts = [
    {"name": "shirt", "image": Assets.assetsShirt},
    {"name": "tshirt", "image": Assets.assetsTshirt},
    {"name": "jacket", "image": Assets.assetsJacket},
    {"name": "blue", "image": Assets.assetsBlue},
    {
      "name": "Black Tee",
      "image": "assets/black_tee_front.png",
      "route": Routs.productDetails,
    },
  ];

  HomeBloc() : super(const HomeState(status: BaseStatus.success, products: _defaultProducts)) {
    on<LoadHomeDataEvent>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeDataEvent event,
    Emitter<HomeState> emit,
  ) async {
    // Mocking data fetch for products as per rules (UI / Presentation only)
    emit(state.copyWith(
      status: BaseStatus.success,
      products: _defaultProducts,
    ));
  }

}

