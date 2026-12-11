import 'dart:async';
import 'package:flutter/material.dart';
import '../app.dart';
import 'onboading_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(seconds: 2),
        () => goTo(context, const OnboardingPage()));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Mascot(),
            const SizedBox(height: 24),
            Text('PawCare Nepal', style: heading(30)),
          ]),
        ),
      );
}