import '../app_config.dart';

abstract class ApiConstants {
  static final String baseUrl = AppConfig.instance.supabaseUrl;

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refresh = '/auth/refresh';

  static const String refreshDio = 'refreshDio';
  static const String authDio = 'authDio';
}
