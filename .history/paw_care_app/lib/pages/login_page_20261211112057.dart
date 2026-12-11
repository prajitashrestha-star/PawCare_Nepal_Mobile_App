import 'package:flutter/material.dart';
import '../app.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

// Text box (also used on Signup page)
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

// Email check (used on Signup page)
String? checkEmail(String? value) {
  if (value == null || !value.contains('@')) {
    return 'Enter a valid email';
  }
  return null;
}

// Password check (used on Signup page)
String? checkPassword(String? value) {
  if (value == null || value.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}

// Go to dashboard
void openDashboard(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => const DashboardPage()),
    (route) => false,
  );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Good to see you!', style: heading()),
          const SizedBox(height: 24),
          const TextField(decoration: InputDecoration(labelText: 'Email')),
          const SizedBox(height: 16),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: 'Password'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              openDashboard(context);
            },
            child: const Text('Login'),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(import 'package:flutter/material.dart';
import '../app.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

// Text box (used on Signup page)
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

// Email check (used on Signup page)
String? checkEmail(String? value) {
  if (value == null || !value.contains('@')) {
    return 'Enter a valid email';
  }
  return null;
}

// Password check (used on Signup page)
String? checkPassword(String? value) {
  if (value == null || value.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}

// Go to dashboard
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Good to see you!', style: heading()),
          const SizedBox(height: 24),
          const TextField(decoration: InputDecoration(labelText: 'Email')),
          const SizedBox(height: 16),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(labelText: 'Password'),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              openDashboard(context);
            },
            child: const Text('Login'),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignupPage()),
              );
            },
            child: const Text('Don’t have an account? Register'),
          ),
        ],
      ),
    );
  }
}
                context,
                MaterialPageRoute(builder: (context) => const SignupPage()),
              );
            },
            child: const Text('Don’t have an account? Register'),
          ),
        ],
      ),
    );
  }
}