import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseClient client = SupabaseClient(
    'https://bxufywagtoiqgvcrfmai.supabase.co',
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4dWZ5d2FndG9pcWd2Y3JmbWFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3NDMwMjMsImV4cCI6MjA3ODMxOTAyM30.JgwGbUtEEOYSbuaWpMGSy04SVgEkbfhFt_fDYbASELU',
  );

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://bxufywagtoiqgvcrfmai.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4dWZ5d2FndG9pcWd2Y3JmbWFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3NDMwMjMsImV4cCI6MjA3ODMxOTAyM30.JgwGbUtEEOYSbuaWpMGSy04SVgEkbfhFt_fDYbASELU',
    );
  }

  // Ambil data penduduk
  Future<List<Map<String, dynamic>>> getPenduduk() async {
    final response = await client.from('penduduk').select();
    return List<Map<String, dynamic>>.from(response);
  }

  // Tambah data penduduk
  Future<void> insertPenduduk(Map<String, dynamic> data) async {
    await client.from('penduduk').insert(data);
  }

  // Hapus data
  Future<void> deletePenduduk(String id) async {
    await client.from('penduduk').delete().eq('id', id);
  }
}
