import 'package:flutter/material.dart';
import '../app.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

Widget field(String label, TextEditingController controller,
    String? Function(String?) validator, {bool secret = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: controller,
      validator: validator,
      obscureText: secret,
      decoration: InputDecoration(labelText: label),
    ),
  );
}

String? checkEmail(String? value) {
  if (value == null || !value.contains('@')) {
    return 'Enter a valid email';
  }
  return null;
}

String? checkPassword(String? value) {
  if (value == null || value.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}

void openDashboard(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => const DashboardPage()),
    (route) => false,
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 24),
              const Center(child: Mascot(size: 140)),
              const SizedBox(height: 24),
              Text(
                'Good to see you!',
                textAlign: TextAlign.center,
                style: heading(28),
              ),
              const SizedBox(height: 8),
              const Text(
                'Log in to care for your pets',
                textAlign: TextAlign.center,
                style: TextStyle(color: grey),
              ),
              const SizedBox(height: 32),
              field('Email', _email, checkEmail),
              field('Password', _password, checkPassword, secret: true),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    openDashboard(context);
                  }
                },
                child: const Text('Login'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignupPage(),
                    ),
                  );
                },
                child: const Text('Don’t have an account? Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}