import 'package:flutter/material.dart';
import '../app.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = PageController();
  int index = 0;

  static const slides = [
    (Icons.pets, 'Welcome to PawCare', 'A little care for your best friend.'),
    (Icons.monitor_heart_outlined, 'Keep track of health',
        'Your pet’s health details, together in one place.'),
    (Icons.event_available_outlined, 'Never miss a visit',
        'Stay on top of reminders and appointments.'),
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void next() {
    if (index == slides.length - 1) {
      goTo(context, const LoginPage());
    } else {
      controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                    onPressed: () => goTo(context, const LoginPage()),
                    child: const Text('Skip')),
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: slides.length,
                  onPageChanged: (i) => setState(() => index = i),
                  itemBuilder: (_, i) {
                    final (icon, title, body) = slides[i];
                    return Center(
                      child: SingleChildScrollView(
                        child: Column(children: [
                          i == 0
                              ? const Mascot(size: 220)
                              : CircleAvatar(
                                  radius: 110,
                                  backgroundColor: mist,
                                  child: Icon(icon, size: 96, color: green)),
                          const SizedBox(height: 32),
                          Text(title,
                              textAlign: TextAlign.center, style: heading(26)),
                          const SizedBox(height: 12),
                          Text(body,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: grey)),
                        ]),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  slides.length,
                  (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: i == index ? green : line,
                        borderRadius: BorderRadius.circular(4)),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                  onPressed: next,
                  child: Text(
                      index == slides.length - 1 ? 'Get Started' : 'Next')),
            ]),
          ),
        ),
      );
}