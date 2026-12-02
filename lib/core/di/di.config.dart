// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

import '../../config/api/api_consumer.dart' as _i937;
import '../../config/api/dio_consumer.dart' as _i180;
import '../../config/cache/token_storage.dart' as _i839;
import '../../config/network/connectivity_cubit.dart' as _i206;
import '../../config/network/network_info.dart' as _i492;
import '../cubits/app_flow_cubit.dart' as _i49;
import '../cubits/theme_cubit.dart' as _i525;
import '../services/supabase/supabase_auth_service.dart' as _i917;
import '../services/supabase/supabase_database_service.dart' as _i480;
import '../services/supabase/supabase_storage_service.dart' as _i208;
import '../utils/shared_prefs_helper.dart' as _i964;
import 'modules.dart' as _i738;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final modules = _$Modules();
    gh.singleton<_i49.AppFlowCubit>(() => _i49.AppFlowCubit());
    gh.singleton<_i525.ThemeCubit>(() => _i525.ThemeCubit());
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => modules.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => modules.secureStorage);
    gh.lazySingleton<_i454.SupabaseClient>(() => modules.supabaseClient);
    gh.lazySingleton<_i161.InternetConnection>(
      () => modules.internetConnection,
    );
    gh.lazySingleton<_i361.Dio>(
      () => modules.plainDio(),
      instanceName: 'refreshDio',
    );
    gh.lazySingleton<_i839.TokenStorage>(
      () => _i839.TokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i917.SupabaseAuthService>(
      () => _i917.SupabaseAuthService(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i480.SupabaseDatabaseService>(
      () => _i480.SupabaseDatabaseService(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i208.SupabaseStorageService>(
      () => _i208.SupabaseStorageService(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i964.SharedPrefsHelper>(
      () => _i964.SharedPrefsHelper(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i492.NetworkInfo>(
      () => _i492.NetworkInfoImpl(gh<_i161.InternetConnection>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => modules.authorizedDio(
        gh<_i839.TokenStorage>(),
        gh<_i361.Dio>(instanceName: 'refreshDio'),
      ),
      instanceName: 'authDio',
    );
    gh.lazySingleton<_i206.ConnectivityCubit>(
      () => _i206.ConnectivityCubit(gh<_i492.NetworkInfo>()),
    );
    gh.lazySingleton<_i937.ApiConsumer>(
      () => _i180.DioConsumer(
        gh<_i361.Dio>(instanceName: 'authDio'),
        gh<_i206.ConnectivityCubit>(),
      ),
    );
    return this;
  }
}

class _$Modules extends _i738.Modules {}
