import 'package:flutter/material.dart';
import '../app.dart';
import 'onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Wait 2 seconds, then open onboarding
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        goTo(context, const OnboardingPage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Mascot(size: 160),
            const SizedBox(height: 24),
            Text('PawCare Nepal', style: heading(28)),
          ],
        ),
      ),
    );
  }
}import 'package:flutter/material.dart';
import '../app.dart';
import 'onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Wait 2 seconds, then open onboarding
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        goTo(context, const OnboardingPage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Mascot(size: 160),
            const SizedBox(height: 24),
            Text('PawCare Nepal', style: heading(28)),
          ],
        ),
      ),
    );
  }
}