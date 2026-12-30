import 'package:flutter/material.dart';
import '../app.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirm = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  String? checkName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your name';
    }
    return null;
  }

  String? checkConfirm(String? value) {
    if (value != password.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  void signup() {
    if (formKey.currentState!.validate()) {
      openDashboard(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const Center(child: Mascot(size: 110)),
              const SizedBox(height: 20),
              Text(
                'Join PawCare Nepal',
                textAlign: TextAlign.center,
                style: heading(28),
              ),
              const SizedBox(height: 8),
              const Text(
                'Create an account for you and your pets',
                textAlign: TextAlign.center,
                style: TextStyle(color: grey),
              ),
              const SizedBox(height: 28),
              field('Full name', name, checkName),
              field('Email', email, checkEmail),
              field('Password', password, checkPassword, secret: true),
              field('Confirm password', confirm, checkConfirm, secret: true),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: signup,
                child: const Text('Create account'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}