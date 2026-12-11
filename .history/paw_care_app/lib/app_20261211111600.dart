import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

// App colors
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
    return MaterialApp(
      title: 'PawCare Nepal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: green,
        scaffoldBackgroundColor: cream,

        // Top bar
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: green,
        ),

        // Text boxes
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        // Buttons
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: sage,
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// Go to a new page (old page is removed)
void goTo(BuildContext context, Widget page) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => page),
  );
}

// Green title text. Default size is 24.
TextStyle heading([double size = 24]) {
  return TextStyle(
    fontSize: size,
    fontWeight: FontWeight.bold,
    color: green,
  );
}

// Round pet picture
class Mascot extends StatelessWidget {
  final double size;

  const Mascot({super.key, this.size = 180});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: sage,
      backgroundImage: const AssetImage('assets/image/paw_care.jpg'),
    );
  }
}