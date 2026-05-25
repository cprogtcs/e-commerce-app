import 'package:ecommerce_app/features/splash/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CheckAuthUseCase {
  final AuthRepo repo;

  CheckAuthUseCase(this.repo);

  Future<bool> call() async {
    return await repo.isLoggedIn();
  }
}
