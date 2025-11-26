import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Register
  Future<void> signUp(String email, String password) async {
    try {
      final res = await supabase.auth.signUp(email: email, password: password);
      if (res.user == null) throw Exception('Gagal register');
    } catch (e) {
      throw Exception('Register error: $e');
    }
  }

  // Login
  Future<void> signIn(String email, String password) async {
    try {
      final res = await supabase.auth.signInWithPassword(
          email: email, password: password);
      if (res.user == null) throw Exception('Gagal login');
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  // Logout
  Future<void> signOut() async {
    try {
      await supabase.auth.signOut();
    } catch (e) {
      throw Exception('Logout error: $e');
    }
  }

  // Current user
  User? get currentUser => supabase.auth.currentUser;
}