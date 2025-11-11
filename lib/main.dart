import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:kelurahan_randusari/pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://bxufywagtoiqgvcrfmai.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4dWZ5d2FndG9pcWd2Y3JmbWFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3NDMwMjMsImV4cCI6MjA3ODMxOTAyM30.JgwGbUtEEOYSbuaWpMGSy04SVgEkbfhFt_fDYbASELU',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Kelurahan Randusari',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const LoginPage(),
    );
  }
}
