import 'package:flutter/material.dart';
import 'package:pceut/pages/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pceut/pages/profile_scren.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      //listen to auth state changes
      stream: Supabase.instance.client.auth.onAuthStateChange,

      //build appropiate page based on auth state
      builder: (context, snapshot) {
        //loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        //check if there is valid auth session
        final session = snapshot.hasData ? snapshot.data!.session : null;

        //if user is not null, return home
        if (session != null) {
          return const ProfileScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
