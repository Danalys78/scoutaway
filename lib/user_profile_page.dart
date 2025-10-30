import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:scoutaway/services/authentication_service.dart';
import 'main.dart';
import 'login_page.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await context.read<AuthenticationService>().signOut();
    await context.read<AuthenticationService>().signInAnonymously();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<User?>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (user?.isAnonymous ?? true)
              const Text('You are not signed in')
            else ...[
              Text('Name: ${user?.displayName ?? 'N/A'}'),
              Text('Email: ${user?.email ?? 'N/A'}'),
            ],
            const SizedBox(height: 20),
            if (user?.isAnonymous ?? true)
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
                child: const Text('Sign In'),
              )
            else
              ElevatedButton(
                onPressed: () => _logout(context),
                child: const Text('Logout'),
              ),
          ],
        ),
      ),
    );
  }
}
