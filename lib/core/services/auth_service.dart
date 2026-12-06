import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  SupabaseClient? get _client {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  User? get currentUser => _client?.auth.currentUser;
  Session? get currentSession => _client?.auth.currentSession;
  bool get isAuthenticated => currentSession != null;

  Stream<AuthState> get onAuthStateChange {
    final client = _client;
    if (client == null) {
      return const Stream.empty();
    }
    return client.auth.onAuthStateChange;
  }

  /// Register a new Student account.
  /// Enforces password min 8 characters before sending to Supabase.
  Future<AuthResponse> signUpStudent({
    required String email,
    required String password,
    required String fullName,
    required String nim,
    required String prodi,
  }) async {
    final client = _client;
    if (client == null) {
      throw const AuthException('Supabase client is not initialized.');
    }

    final cleanEmail = email.trim();
    final cleanPassword = password;
    final cleanName = fullName.trim();
    final cleanNim = nim.trim();
    final cleanProdi = prodi.trim();

    if (cleanPassword.length < 8) {
      throw const AuthException('Password must be at least 8 characters long.');
    }

    final response = await client.auth.signUp(
      email: cleanEmail,
      password: cleanPassword,
      data: {
        'full_name': cleanName,
        'role': 'student',
        'nim': cleanNim,
        'program_studi': cleanProdi,
      },
    );

    final user = response.user;
    if (user != null) {
      await _ensureProfilesExist(
        client: client,
        userId: user.id,
        email: cleanEmail,
        fullName: cleanName,
        nim: cleanNim,
        prodi: cleanProdi,
      );
    }

    return response;
  }

  /// Ensures both `profiles` and `student_profiles` exist for the user ID.
  Future<void> _ensureProfilesExist({
    required SupabaseClient client,
    required String userId,
    required String email,
    required String fullName,
    required String nim,
    required String prodi,
  }) async {
    try {
      // Upsert into `profiles` table
      await client.from('profiles').upsert({
        'id': userId,
        'email': email,
        'full_name': fullName,
        'role': 'student',
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (_) {
      // Fail gracefully if trigger or RLS handled it
    }

    try {
      // Upsert into `student_profiles` table
      await client.from('student_profiles').upsert({
        'id': userId,
        'nim': nim,
        'program_studi': prodi,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (_) {
      // Fail gracefully if trigger or RLS handled it
    }
  }

  /// Login with email & password.
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final client = _client;
    if (client == null) {
      throw const AuthException('Supabase client is not initialized.');
    }

    final cleanEmail = email.trim();
    final response = await client.auth.signInWithPassword(
      email: cleanEmail,
      password: password,
    );

    return response;
  }

  /// Logout current session.
  Future<void> signOut() async {
    final client = _client;
    if (client != null) {
      await client.auth.signOut();
    }
  }
}
