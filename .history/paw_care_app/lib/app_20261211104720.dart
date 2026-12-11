import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

const green = Color(0xFF44694A);
const sage = Color(0xFFBAD6AD);
const mist = Color(0xFFEDF3E8);
const cream = Color(0xFFFEFEF8);
const line = Color(0xFFDCE5D8);
const grey = Color(0xFF6F746E);

class PawCareApp extends StatelessWidget {
  const PawCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: c));
    return MaterialApp(
      title: 'PawCare Nepal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green, primary: green),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(
            backgroundColor: cream, foregroundColor: green),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          enabledBorder: border(line),
          focusedBorder: border(green),
          errorBorder: border(Colors.red),
          focusedErrorBorder: border(Colors.red),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: sage,
            foregroundColor: const Color(0xFF1F3323),
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

void goTo(BuildContext context, Widget page) => Navigator.pushReplacement(
    context, MaterialPageRoute(builder: (_) => page));

TextStyle heading([double size = 24]) =>
    TextStyle(fontSize: size, fontWeight: FontWeight.w700, color: green);

class Mascot extends StatelessWidget {
  const Mascot({super.key, this.size = 180});
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(color: sage, shape: BoxShape.circle),
        child: Image.asset('assets/image/husky.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.pets, size: size * .5, color: green)),
      );
}