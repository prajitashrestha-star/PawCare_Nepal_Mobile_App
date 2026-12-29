import 'package:flutter/material.dart';
import '../app.dart';
import 'login_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                SizedBox(height: constraints.maxHeight * 0.1),
                const Mascot(size: 220),
                const SizedBox(height: 32),
                Text(
                  'Your pet’s care in one place',
                  textAlign: TextAlign.center,
                  style: heading(28),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Keep track of your pets, vaccines and vet visits.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: grey, fontSize: 16),
                ),
                const SizedBox(height: 40),
                FilledButton(
                  onPressed: () => goTo(context, const LoginPage()),
                  child: const Text('Get started'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}