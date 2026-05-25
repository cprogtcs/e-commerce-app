class SplashState {
  final bool isLoading;

  final bool isAuthenticated;

  final bool isUnAuthenticated;

  const SplashState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.isUnAuthenticated = false,
  });

  SplashState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    bool? isUnAuthenticated,
  }) {
    return SplashState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isUnAuthenticated: isUnAuthenticated ?? this.isUnAuthenticated,
    );
  }
}
