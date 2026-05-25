import 'package:ecommerce_app/features/splash/presentation/blocs/splash_event.dart';
import 'package:ecommerce_app/features/splash/presentation/blocs/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class SplashBloc
    extends Bloc<SplashEvent, SplashState> {

  SplashBloc() : super(const SplashState()) {

    on<CheckAuthEvent>((event, emit) async {

      emit(
        state.copyWith(
          isLoading: false,
          isAuthenticated:false,
          isUnAuthenticated: true,
        ),
      );

      await Future.delayed(
        const Duration(seconds: 2),
      );

      final bool isLoggedIn = false;

      emit(
        state.copyWith(
          isLoading: false,
          isAuthenticated: isLoggedIn,
          isUnAuthenticated: !isLoggedIn,
        ),
      );
    });
  }
}