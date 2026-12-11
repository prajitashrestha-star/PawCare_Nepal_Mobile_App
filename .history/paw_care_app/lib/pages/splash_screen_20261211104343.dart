
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.pets,
              size: 100,class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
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
        body: SafeArea(
          child: Column(children: [
            const Spacer(),
            const Center(child: Mascot()),
            const SizedBox(height: 24),
            Text('PawCare Nepal', style: heading(30)),
            const Spacer(),
            const SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 3)),
            const SizedBox(height: 40),
          ]),
        ),
      );
}

              color: Colors.green,
            ),

            SizedBox(height: 20),

            Text(
              'PawCare Nepal',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Care for your pets, every day!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 40),

            CircularProgressIndicator(
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}
