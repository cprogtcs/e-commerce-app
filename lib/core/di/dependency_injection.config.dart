// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/splash/data/repo/auth_repo_impl.dart' as _i465;
import '../../features/splash/domain/repo/auth_repo.dart' as _i863;
import '../../features/splash/domain/usecases/check_auth_use_case.dart'
    as _i733;
import '../../features/splash/presentation/blocs/splash_bloc.dart' as _i145;
import '../error/network/network_info.dart' as _i4;
import 'dependency_injection.dart' as _i9;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final registerModule = _$RegisterModule();
  await gh.factoryAsync<_i460.SharedPreferences>(
    () => registerModule.getSharedPreferences(),
    preResolve: true,
  );
  gh.lazySingleton<_i973.InternetConnectionChecker>(
    () => registerModule.internetConnectionChecker,
  );
  gh.lazySingleton<_i145.SplashBloc>(() => _i145.SplashBloc());
  gh.lazySingleton<_i465.LocalDataSource>(() => _i465.LocalDataSourceImpl());
  gh.lazySingleton<_i733.CheckAuthUseCase>(
    () => _i733.CheckAuthUseCase(gh<_i863.AuthRepo>()),
  );
  gh.lazySingleton<_i4.NetworkInfo>(
    () => _i4.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
  );
  return getIt;
}

class _$RegisterModule extends _i9.RegisterModule {}
