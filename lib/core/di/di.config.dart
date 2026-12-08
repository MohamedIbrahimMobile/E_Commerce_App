// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../features/ui/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i65;
import '../../features/ui/auth/data/data_sources/remote/auth_remote_data_source_impl.dart'
    as _i92;
import '../../features/ui/auth/data/repository/auth_repository_impl.dart'
    as _i448;
import '../../features/ui/auth/domain/repositories/auth_repository.dart'
    as _i1010;
import '../../features/ui/auth/domain/use_case/login_use_case.dart' as _i203;
import '../../features/ui/auth/domain/use_case/register_use_case.dart' as _i107;
import '../../features/ui/auth/feature/login/cubit/login_cubit.dart' as _i592;
import '../../features/ui/auth/feature/register/cubit/register_cubit.dart'
    as _i745;
import '../cache/shared_prefs/shared_prefs_utils.dart' as _i633;
import '../network/api_client.dart' as _i557;
import '../network/get_it_module.dart' as _i601;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final getItModule = _$GetItModule();
    gh.lazySingleton<_i633.SharedPrefsUtils>(() => _i633.SharedPrefsUtils());
    gh.lazySingleton<_i361.BaseOptions>(() => getItModule.baseOptions);
    gh.lazySingleton<_i528.PrettyDioLogger>(() => getItModule.prettyDioLogger);
    gh.lazySingleton<_i895.Connectivity>(() => getItModule.connectivity);
    gh.lazySingleton<_i361.Dio>(
      () => getItModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.factory<_i557.ApiClient>(() => _i557.ApiClient(gh<_i361.Dio>()));
    gh.factory<_i65.AuthRemoteDataSource>(
      () => _i92.AuthRemoteDataSourceImpl(apiClient: gh<_i557.ApiClient>()),
    );
    gh.factory<_i1010.AuthRepository>(
      () => _i448.AuthRepositoryImpl(
        authRemoteDataSource: gh<_i65.AuthRemoteDataSource>(),
        connectivity: gh<_i895.Connectivity>(),
        prefsUtils: gh<_i633.SharedPrefsUtils>(),
      ),
    );
    gh.lazySingleton<_i203.LoginUseCase>(
      () => _i203.LoginUseCase(authRepository: gh<_i1010.AuthRepository>()),
    );
    gh.factory<_i107.RegisterUseCase>(
      () => _i107.RegisterUseCase(authRepository: gh<_i1010.AuthRepository>()),
    );
    gh.factory<_i745.RegisterCubit>(
      () => _i745.RegisterCubit(registerUseCase: gh<_i107.RegisterUseCase>()),
    );
    gh.factory<_i592.LoginCubit>(
      () => _i592.LoginCubit(loginUseCase: gh<_i203.LoginUseCase>()),
    );
    return this;
  }
}

class _$GetItModule extends _i601.GetItModule {}
