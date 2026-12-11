import 'package:flutter/material.dart';
import '../app.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in [name, email, password, confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sign up')),
        body: Form(
          key: form,
          child: ListView(padding: const EdgeInsets.all(24), children: [
            Text('Join PawCare Nepal', style: heading()),
            const SizedBox(height: 24),
            field('Full name', name,
                (v) => (v?.trim().isEmpty ?? true) ? 'Enter your name' : null),
            field('Email', email, checkEmail),
            field('Password', password, checkPassword, secret: true),
            field('Confirm password', confirm,
                (v) => v == password.text ? null : 'Passwords do not match',
                secret: true),
            FilledButton(
                onPressed: () {
                  if (form.currentState!.validate()) openDashboard(context);
                },
                child: const Text('Create Account')),
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Already have an account? Login')),
          ]),
        ),
      );
}