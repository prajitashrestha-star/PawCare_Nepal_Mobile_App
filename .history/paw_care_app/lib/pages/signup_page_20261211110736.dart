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

  // Checks the name
  String? checkName(String? value) {
    String text = (value ?? '').trim();
    if (text.isEmpty) {
      return 'Enter your name';
    }
    return null;
  }

  // Checks both passwords are the same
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

  void goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Join PawCare Nepal', style: heading()),
            const SizedBox(height: 24),

            field('Full name', name, checkName),
            field('Email', email, checkEmail),
            field('Password', password, checkPassword, secret: true),
            field('Confirm password', confirm, checkConfirm, secret: true),

            FilledButton(
              onPressed: signup,
              child: const Text('Create Account'),
            ),

            TextButton(
              onPressed: goBack,
              child: const Text('Already have an account? Login'),
            ),
          ],
        ),
      ),
    );
  }
}