part of 'profile_bloc.dart';

class ProfileInfo extends Equatable {
  final String name;
  final String avatarPath;
  final bool isVerified;
  final int ordersCount;

  const ProfileInfo({
    required this.name,
    required this.avatarPath,
    required this.isVerified,
    required this.ordersCount,
  });

  @override
  List<Object?> get props => [name, avatarPath, isVerified, ordersCount];
}

class ProfileState extends Equatable {
  final BaseStatus status;
  final ProfileInfo? profile;
  final bool isLoggedOut;
  final String? errorMessage;

  const ProfileState({
    this.status = BaseStatus.initial,
    this.profile,
    this.isLoggedOut = false,
    this.errorMessage,
  });

  ProfileState copyWith({
    BaseStatus? status,
    ProfileInfo? profile,
    bool? isLoggedOut,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      isLoggedOut: isLoggedOut ?? this.isLoggedOut,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, isLoggedOut, errorMessage];
}
