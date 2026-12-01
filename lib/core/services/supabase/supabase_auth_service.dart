import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

@LazySingleton()
class SupabaseAuthService {
  final SupabaseClient _client;
  new(this._client);

  
}
