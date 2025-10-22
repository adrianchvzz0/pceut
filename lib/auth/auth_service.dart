import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;
  //Sign In with email and password

  Future<AuthResponse> signInWithCredentials(
    String email,
    String password,
  ) async {
    return await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  //Sign up with email and password

  Future<AuthResponse> signUpWithCredentials(
    String email,
    String password,
  ) async {
    return await supabase.auth.signUp(email: email, password: password);
  }

  //Sign out

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  //Get user
  String? getCurrentUser() {
    final session = supabase.auth.currentSession;
    final user = session?.user;
    return user?.email;
  }
}
