class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = PageController();
  int index = 0;

  static const slides = [
    (null, 'Welcome to PawCare', 'A little care for your best friend.'),
    (
      Icons.monitor_heart_outlined,
      'Keep track of health',
      'Your pet’s health details, together in one place.'
    ),
    (
      Icons.event_available_outlined,
      'Never miss a visit',
      'Stay on top of reminders and appointments.'
    ),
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
                          icon == null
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
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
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
              const SizedBox(height: 16),
              const Brand(),
            ]),
          ),
        ),
      );
}

class Field extends StatefulWidget {
  const Field(this.label, this.controller, this.validator,
      {super.key, this.secret = false, this.hint, this.keyboard});
  final String label;
  final String? hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool secret;
  final TextInputType? keyboard;

  @override
  State<Field> createState() => _FieldState();
}

class _FieldState extends State<Field> {
  late bool hidden = widget.secret;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.label,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextFormField(
            controller: widget.controller,
            validator: widget.validator,
            obscureText: hidden,
            keyboardType: widget.keyboard,
            decoration: InputDecoration(
              hintText: widget.hint,
              suffixIcon: widget.secret
                  ? IconButton(
                      tooltip: hidden ? 'Show password' : 'Hide password',
                      icon: Icon(hidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                      onPressed: () => setState(() => hidden = !hidden))
                  : null,
            ),
          ),
        ]),
      );
}

String? checkEmail(String? v) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
        ? null
        : 'Enter a valid email';
String? checkPassword(String? v) =>
    (v?.length ?? 0) >= 6 ? null : 'Use at least 6 characters';