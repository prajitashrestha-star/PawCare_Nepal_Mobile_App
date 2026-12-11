import 'package:flutter/material.dart';
import '../app.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController controller = PageController();
  int index = 0;

  List<IconData> icons = [Icons.pets, Icons.monitor_heart_outlined, Icons.event_available_outlined];
  List<String> titles = ['Welcome to PawCare', 'Keep track of health', 'Never miss a visit'];
  List<String> texts = [
    'A little care for your best friend.',
    'Your pet’s health details, together in one place.',
    'Stay on top of reminders and appointments.',
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void next() {
    if (index == 2) {
      goTo(context, const LoginPage());
    } else {
      controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    goTo(context, const LoginPage());
                  },
                  child: const Text('Skip'),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: 3,
                  onPageChanged: (i) {
                    setState(() {
                      index = i;
                    });
                  },
                  itemBuilder: (context, i) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        i == 0
                            ? const Mascot(size: 220)
                            : CircleAvatar(
                                radius: 110,
                                backgroundColor: mist,
                                child: Icon(icons[i], size: 96, color: green),
                              ),
                        const SizedBox(height: 32),
                        Text(titles[i], textAlign: TextAlign.center, style: heading(26)),
                        const SizedBox(height: 12),
                        Text(texts[i], textAlign: TextAlign.center, style: const TextStyle(color: grey)),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 3; i++)
                    Container(
                      margin: const EdgeInsets.all(4),
                      width: i == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == index ? green : line,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: next,
                child: Text(index == 2 ? 'Get Started' : 'Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}