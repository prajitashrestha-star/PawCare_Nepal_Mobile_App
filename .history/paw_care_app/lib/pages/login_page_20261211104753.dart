import 'package:flutter/material.dart';
import '../app.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

Widget field(String label, TextEditingController controller,
        String? Function(String?) validator, {bool secret = false}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: secret,
        decoration: InputDecoration(labelText: label),
      ),
    );

String? checkEmail(String? v) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
        ? null
        : 'Enter a valid email';

String? checkPassword(String? v) =>
    (v?.length ?? 0) >= 6 ? null : 'Use at least 6 characters';

void openDashboard(BuildContext context) => Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (_) => const DashboardPage()),
    (_) => false);

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Login')),
        body: Form(
          key: form,
          child: ListView(padding: const EdgeInsets.all(24), children: [
            Text('Good to see you!', style: heading()),
            const SizedBox(height: 8),
            const Text('Log in to care for your pet.'),
            const SizedBox(height: 24),
            field('Email', email, checkEmail),
            field('Password', password, checkPassword, secret: true),
            FilledButton(
                onPressed: () {
                  if (form.currentState!.validate()) openDashboard(context);
                },
                child: const Text('Login')),
            const SizedBox(height: 16),
            TextButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignupPage())),
                child: const Text('Don’t have an account? Register')),
          ]),
        ),
      );
}