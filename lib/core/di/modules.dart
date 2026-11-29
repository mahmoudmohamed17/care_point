import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/api/api_constants.dart';
import '../../config/cache/token_storage.dart';
import '../../config/network/dio_factory.dart';

@module
abstract class Modules {
  @preResolve
  @singleton
  Future<SharedPreferences> get sharedPreferences => SharedPreferences.getInstance();
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @Named(ApiConstants.refreshDio)
  @lazySingleton
  Dio plainDio() => DioFactory.plain();

  @Named(ApiConstants.authDio)
  @lazySingleton
  Dio authorizedDio(
    TokenStorage tokens,
    @Named(ApiConstants.refreshDio) Dio refresh,
  ) => DioFactory.authorized(tokens, refresh);

  @lazySingleton
  InternetConnection get internetConnection => InternetConnection();
}
