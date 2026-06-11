part of 'home_bloc.dart';

class HomeState extends Equatable {
  final BaseStatus status;
  final List<Map<String, String>> products;
  final String? errorMessage;

  const HomeState({
    this.status = BaseStatus.initial,
    this.products = const [],
    this.errorMessage,
  });

  HomeState copyWith({
    BaseStatus? status,
    List<Map<String, String>>? products,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, products, errorMessage];
}
