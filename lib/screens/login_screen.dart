import 'package:flutter/material.dart';

import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../contract/services.dart';
import '../theme.dart';
import 'doctors_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  String email = '', password = '', error = '';
  bool busy = false;
  Future<void> submit(bool register) async {
    final auth = ServiceScope.of(context).auth;
    setState(() {
      busy = true;
      error = '';
    });
    try {
      if (register) {
        await auth.register(email.trim(), password);
      } else {
        await auth.signIn(email.trim(), password);
      }
      if (mounted)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DoctorsScreen()),
        );
    } on AuthFailure catch (e) {
      if (mounted) setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Icon(Icons.local_hospital, size: 60, color: teal),
              const Text(
                'MediBook',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: teal,
                ),
              ),
              const Text('Student ID: 2200217', style: detailStyle),
              const SizedBox(height: 24),
              TextFormField(
                key: K.email,
                onChanged: (v) => email = v,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: K.password,
                onChanged: (v) => password = v,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                key: K.signIn,
                onPressed: busy ? null : () => submit(false),
                child: const Text('Sign in'),
              ),
              TextButton(
                key: K.register,
                onPressed: busy ? null : () => submit(true),
                child: const Text('Create account'),
              ),
              if (error.isNotEmpty)
                Text(
                  error,
                  key: K.loginError,
                  style: const TextStyle(color: Colors.red),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
