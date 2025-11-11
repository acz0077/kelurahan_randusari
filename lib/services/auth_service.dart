import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = SupabaseClient(
    'https://bxufywagtoiqgvcrfmai.supabase.co',
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4dWZ5d2FndG9pcWd2Y3JmbWFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3NDMwMjMsImV4cCI6MjA3ODMxOTAyM30.JgwGbUtEEOYSbuaWpMGSy04SVgEkbfhFt_fDYbASELU',
  );

  Future<bool> signIn(String email, String password) async {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    return response.session != null;
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  User? get currentUser => supabase.auth.currentUser;
}
