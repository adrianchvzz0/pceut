import 'package:flutter/material.dart';
import 'package:pceut/auth/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  //supabase init
  await Supabase.initialize(
    url: 'https://gnihdcxdxoddjqrgzjlc.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImduaWhkY3hkeG9kZGpxcmd6amxjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA5OTYwMzcsImV4cCI6MjA3NjU3MjAzN30.1O2hNiY8vgt20vAoDv03oFRMF5e1USXguJt9HFsR0r4',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const AuthGate());
  }
}
