import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../config/error_handler/guard_supabase.dart';

@LazySingleton()
class SupabaseAuthService {
  final SupabaseClient _client;
  new(this._client);

  User? get currentUser => _client.auth.currentUser;
  Stream<AuthState> get authChanges => _client.auth.onAuthStateChange;

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) => guardSupabase(
    () => _client.auth.signInWithPassword(
      password: password,
      email: email,
    ),
  );

  Future<AuthResponse> signUp({
    required String email,
    required String password,
    Map<String, dynamic>? data,
  }) => guardSupabase(
    () => _client.auth.signUp(
      password: password,
      email: email,
      data: data,
    ),
  );

  Future<void> signOut() => guardSupabase(() => _client.auth.signOut());

  Future<void> resetPasswordForEmail(String email) => guardSupabase(() => _client.auth.resetPasswordForEmail(email));
}
