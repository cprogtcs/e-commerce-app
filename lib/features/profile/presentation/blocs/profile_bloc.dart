import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../generated/assets.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState()) {
    on<ProfileStarted>(_onStarted);
    on<LogoutPressed>(_onLogoutPressed);
  }

  Future<void> _onStarted(
    ProfileStarted event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: BaseStatus.loading));
    try {
      // Profile data arrives ready-made in the presentation layer.
      const profile = ProfileInfo(
        name: 'Mrh Raju',
        avatarPath: Assets.assetsGuy,
        isVerified: true,
        ordersCount: 3,
      );
      emit(state.copyWith(status: BaseStatus.success, profile: profile));
    } catch (e) {
      emit(state.copyWith(status: BaseStatus.error, errorMessage: e.toString()));
    }
  }

  void _onLogoutPressed(LogoutPressed event, Emitter<ProfileState> emit) =>
      emit(state.copyWith(isLoggedOut: true));
}
