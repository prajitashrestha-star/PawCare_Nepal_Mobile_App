import 'package:flutter/material.dart';
import '../app.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

// A text box with a label (used on Login and Signup pages)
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

// Checks the email
String? checkEmail(String? value) {
  String email = (value ?? '').trim();
  if (!email.contains('@') || !email.contains('.')) {
    return 'Enter a valid email';
  }
  return null;
}

// Checks the password
String? checkPassword(String? value) {
  String password = value ?? '';
  if (password.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}

// Opens dashboard and removes all old pages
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
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void login() {
    if (formKey.currentState!.validate()) {
      openDashboard(context);
    }
  }

  void openSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignupPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Good to see you!', style: heading()),
            const SizedBox(height: 8),
            const Text('Log in to care for your pet.'),
            const SizedBox(height: 24),

            field('Email', email, checkEmail),
            field('Password', password, checkPassword, secret: true),

            FilledButton(
              onPressed: login,
              child: const Text('Login'),
            ),
            const SizedBox(height: 16),

            TextButton(
              onPressed: openSignup,
              child: const Text('Don’t have an account? Register'),
            ),
          ],
        ),
      ),
    );
  }
}