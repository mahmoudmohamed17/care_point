import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment { development, production }

class AppConfig {
  const AppConfig._({
    required this.env,
    required this.supabaseUrl,
    required this.supabaseKey,
  });

  final Environment env;
  final String supabaseUrl;
  final String supabaseKey;

  // hiCarePoint@12
  bool get isProduction => env == Environment.production;

  static const _envName = String.fromEnvironment('ENV');

  static late final AppConfig instance;

  static Future<void> load() async {
    // Throws if ENV is missing or misspelled, so there is no silent default.
    final Environment env = Environment.values.byName(_envName);

    final String file = switch (env) {
      Environment.development => 'assets/env/dev.env',
      Environment.production => 'assets/env/prod.env',
    };

    await dotenv.load(fileName: file);

    instance = AppConfig._(
      env: env,
      supabaseUrl: dotenv.get('SUPABASE_URL'),
      supabaseKey: dotenv.get('SUPABASE_KEY'),
    );
  }
}
