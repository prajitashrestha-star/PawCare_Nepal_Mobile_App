import 'package:flutter/material.dart';
import '../app.dart' show green, mist;

class CardWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const CardWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: mist,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: green),
        title: Text(title),
        subtitle: Text(subtitle),
      ),
    );
  }
}