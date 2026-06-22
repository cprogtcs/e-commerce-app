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

import '../../features/add_review/data/datasources/remote/add_review_remote_data_source.dart'
    as _i517;
import '../../features/add_review/data/datasources/remote/add_review_remote_data_source_impl.dart'
    as _i272;
import '../../features/add_review/data/repo/add_review_repo_impl.dart'
    as _i1016;
import '../../features/add_review/domain/repo/add_review_repo.dart' as _i1041;
import '../../features/add_review/presentation/blocs/add_review_bloc.dart'
    as _i883;
import '../../features/address/data/datasources/remote/address_remote_data_source.dart'
    as _i324;
import '../../features/address/data/datasources/remote/address_remote_data_source_impl.dart'
    as _i141;
import '../../features/address/data/repo/address_repo_impl.dart' as _i660;
import '../../features/address/domain/repo/address_repo.dart' as _i366;
import '../../features/cart/data/datasources/remote/cart_remote_data_source.dart'
    as _i246;
import '../../features/cart/data/datasources/remote/cart_remote_data_source_impl.dart'
    as _i10;
import '../../features/cart/data/repo/cart_repo_impl.dart' as _i234;
import '../../features/cart/domain/repo/cart_repo.dart' as _i379;
import '../../features/details/data/datasources/remote/details_remote_data_source.dart'
    as _i883;
import '../../features/details/data/datasources/remote/details_remote_data_source_impl.dart'
    as _i544;
import '../../features/details/data/repo/details_repo_impl.dart' as _i643;
import '../../features/details/domain/repo/details_repo.dart' as _i133;
import '../../features/details/presentation/blocs/details_bloc.dart' as _i648;
import '../../features/forget_password/data/datasources/remote/forget_password_remote_data_source.dart'
    as _i283;
import '../../features/forget_password/data/datasources/remote/forget_password_remote_data_source_impl.dart'
    as _i805;
import '../../features/forget_password/data/repo/forget_password_repo_impl.dart'
    as _i576;
import '../../features/forget_password/domain/repo/forget_password_repo.dart'
    as _i699;
import '../../features/forget_password/presentation/blocs/forget_password_bloc.dart'
    as _i595;
import '../../features/home/data/datasources/remote/home_remote_data_source.dart'
    as _i261;
import '../../features/home/data/datasources/remote/home_remote_data_source_impl.dart'
    as _i157;
import '../../features/home/data/repo/home_repo_impl.dart' as _i1024;
import '../../features/home/domain/repo/home_repo.dart' as _i280;
import '../../features/home/presentation/blocs/home_bloc.dart' as _i1061;
import '../../features/login/data/datasources/remote/login_remote_data_source.dart'
    as _i103;
import '../../features/login/data/datasources/remote/login_remote_data_source_impl.dart'
    as _i601;
import '../../features/login/data/repo/login_repo_impl.dart' as _i176;
import '../../features/login/domain/repo/login_repo.dart' as _i0;
import '../../features/login/presentation/blocs/login_bloc.dart' as _i149;
import '../../features/new_card/data/datasources/remote/new_card_remote_data_source.dart'
    as _i539;
import '../../features/new_card/data/datasources/remote/new_card_remote_data_source_impl.dart'
    as _i538;
import '../../features/new_card/data/repo/new_card_repo_impl.dart' as _i12;
import '../../features/new_card/domain/repo/new_card_repo.dart' as _i640;
import '../../features/new_password/data/datasources/remote/new_password_remote_data_source.dart'
    as _i975;
import '../../features/new_password/data/datasources/remote/new_password_remote_data_source_impl.dart'
    as _i289;
import '../../features/new_password/data/repo/new_password_repo_impl.dart'
    as _i661;
import '../../features/new_password/domain/repo/new_password_repo.dart'
    as _i329;
import '../../features/new_password/presentation/blocs/new_password_bloc.dart'
    as _i1052;
import '../../features/payment/data/datasources/remote/payment_remote_data_source.dart'
    as _i373;
import '../../features/payment/data/datasources/remote/payment_remote_data_source_impl.dart'
    as _i963;
import '../../features/payment/data/repo/payment_repo_impl.dart' as _i630;
import '../../features/payment/domain/repo/payment_repo.dart' as _i50;
import '../../features/product_details/presentation/blocs/product_details_bloc.dart'
    as _i395;
import '../../features/reviews/data/datasources/remote/reviews_remote_data_source.dart'
    as _i475;
import '../../features/reviews/data/datasources/remote/reviews_remote_data_source_impl.dart'
    as _i446;
import '../../features/reviews/data/repo/reviews_repo_impl.dart' as _i601;
import '../../features/reviews/domain/repo/reviews_repo.dart' as _i898;
import '../../features/reviews/presentation/blocs/reviews_bloc.dart' as _i447;
import '../../features/sign_up/data/datasources/remote/sign_up_remote_data_source.dart'
    as _i833;
import '../../features/sign_up/data/datasources/remote/sign_up_remote_data_source_impl.dart'
    as _i357;
import '../../features/sign_up/data/repo/sign_up_repo_impl.dart' as _i138;
import '../../features/sign_up/domain/repo/sign_up_repo.dart' as _i543;
import '../../features/sign_up/presentation/blocs/sign_up_bloc.dart' as _i694;
import '../../features/splash/data/repo/auth_repo_impl.dart' as _i465;
import '../../features/splash/domain/repo/auth_repo.dart' as _i863;
import '../../features/splash/domain/usecases/check_auth_use_case.dart'
    as _i733;
import '../../features/splash/presentation/blocs/splash_bloc.dart' as _i145;
import '../../features/verification_code/data/datasources/remote/verification_code_remote_data_source.dart'
    as _i497;
import '../../features/verification_code/data/datasources/remote/verification_code_remote_data_source_impl.dart'
    as _i393;
import '../../features/verification_code/data/repo/verification_code_repo_impl.dart'
    as _i977;
import '../../features/verification_code/domain/repo/verification_code_repo.dart'
    as _i524;
import '../../features/verification_code/presentation/blocs/verification_code_bloc.dart'
    as _i714;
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
  gh.factory<_i883.AddReviewBloc>(() => _i883.AddReviewBloc());
  gh.factory<_i648.DetailsBloc>(() => _i648.DetailsBloc());
  gh.factory<_i149.LoginBloc>(() => _i149.LoginBloc());
  gh.factory<_i395.ProductDetailsBloc>(() => _i395.ProductDetailsBloc());
  gh.factory<_i447.ReviewsBloc>(() => _i447.ReviewsBloc());
  gh.factory<_i694.SignUpBloc>(() => _i694.SignUpBloc());
  gh.lazySingleton<_i973.InternetConnectionChecker>(
    () => registerModule.internetConnectionChecker,
  );
  gh.lazySingleton<_i595.ForgetPasswordBloc>(() => _i595.ForgetPasswordBloc());
  gh.lazySingleton<_i1061.HomeBloc>(() => _i1061.HomeBloc());
  gh.lazySingleton<_i1052.NewPasswordBloc>(() => _i1052.NewPasswordBloc());
  gh.lazySingleton<_i145.SplashBloc>(() => _i145.SplashBloc());
  gh.lazySingleton<_i714.VerificationCodeBloc>(
    () => _i714.VerificationCodeBloc(),
  );
  gh.lazySingleton<_i246.CartRemoteDataSource>(
    () => _i10.CartRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i465.LocalDataSource>(() => _i465.LocalDataSourceImpl());
  gh.lazySingleton<_i539.NewCardRemoteDataSource>(
    () => _i538.NewCardRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i475.ReviewsRemoteDataSource>(
    () => _i446.ReviewsRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i0.LoginRepo>(() => _i176.LoginRepoImpl());
  gh.lazySingleton<_i379.CartRepo>(() => _i234.CartRepoImpl());
  gh.lazySingleton<_i280.HomeRepo>(() => _i1024.HomeRepoImpl());
  gh.lazySingleton<_i517.AddReviewRemoteDataSource>(
    () => _i272.AddReviewRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i329.NewPasswordRepo>(() => _i661.NewPasswordRepoImpl());
  gh.lazySingleton<_i543.SignUpRepo>(() => _i138.SignUpRepoImpl());
  gh.lazySingleton<_i324.AddressRemoteDataSource>(
    () => _i141.AddressRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i50.PaymentRepo>(() => _i630.PaymentRepoImpl());
  gh.lazySingleton<_i1041.AddReviewRepo>(() => _i1016.AddReviewRepoImpl());
  gh.lazySingleton<_i261.HomeRemoteDataSource>(
    () => _i157.HomeRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i975.NewPasswordRemoteDataSource>(
    () => _i289.NewPasswordRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i366.AddressRepo>(() => _i660.AddressRepoImpl());
  gh.lazySingleton<_i133.DetailsRepo>(() => _i643.DetailsRepoImpl());
  gh.lazySingleton<_i640.NewCardRepo>(() => _i12.NewCardRepoImpl());
  gh.lazySingleton<_i283.ForgetPasswordRemoteDataSource>(
    () => _i805.ForgetPasswordRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i699.ForgetPasswordRepo>(
    () => _i576.ForgetPasswordRepoImpl(),
  );
  gh.lazySingleton<_i103.LoginRemoteDataSource>(
    () => _i601.LoginRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i883.DetailsRemoteDataSource>(
    () => _i544.DetailsRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i898.ReviewsRepo>(() => _i601.ReviewsRepoImpl());
  gh.lazySingleton<_i524.VerificationCodeRepo>(
    () => _i977.VerificationCodeRepoImpl(),
  );
  gh.lazySingleton<_i373.PaymentRemoteDataSource>(
    () => _i963.PaymentRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i497.VerificationCodeRemoteDataSource>(
    () => _i393.VerificationCodeRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i833.SignUpRemoteDataSource>(
    () => _i357.SignUpRemoteDataSourceImpl(),
  );
  gh.lazySingleton<_i733.CheckAuthUseCase>(
    () => _i733.CheckAuthUseCase(gh<_i863.AuthRepo>()),
  );
  gh.lazySingleton<_i4.NetworkInfo>(
    () => _i4.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
  );
  return getIt;
}

class _$RegisterModule extends _i9.RegisterModule {}
