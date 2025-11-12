import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:kelurahan_randusari/pages/login_page.dart';

void main() async {
  // supabase setup
  await Supabase.initialize(
    url: "https://bxufywagtoiqgvcrfmai.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4dWZ5d2FndG9pcWd2Y3JmbWFpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3NDMwMjMsImV4cCI6MjA3ODMxOTAyM30.JgwGbUtEEOYSbuaWpMGSy04SVgEkbfhFt_fDYbASELU",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // Listen to auth state changes
      stream: Supabase.instance.client.auth.onAuthStateChange,
      // Build appropriate page based on auth state
      builder: (context, snapshot) {
        // loading..
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        //check if there is a valid session currently
        final session = snapshot.hasData ? snapshot.data!.session : null;

        return MaterialApp(
          title: 'Kelurahan Randusari',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: session != null ? const LoginPage() : const LoginPage(),
        );
      },
    );
  }
}
