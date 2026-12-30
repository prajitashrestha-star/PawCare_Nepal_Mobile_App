import 'package:flutter/material.dart';
import '../app.dart' show sage;
import '../models/pet_model.dart';
import '../widgets/card_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _index = 0;

  static const _titles = ['PawCare Nepal', 'My pets', 'Appointments', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: ListView(
        key: ValueKey(_index),
        padding: const EdgeInsets.all(16),
        children: [
          if (_index == 0 || _index == 1)
            for (final pet in dummyPets)
              CardWidget(
                icon: Icons.pets,
                title: pet.name,
                subtitle: pet.details,
              ),
          if (_index == 0 || _index == 2) ...const [
            CardWidget(
              icon: Icons.vaccines,
              title: 'Bruno: rabies vaccine',
              subtitle: '3 Jan, 10:00 AM',
            ),
            CardWidget(
              icon: Icons.medical_services,
              title: 'Mimi: check-up',
              subtitle: '8 Jan, 2:30 PM',
            ),
          ],
          if (_index == 3)
            const CardWidget(
              icon: Icons.person,
              title: 'Sita Sharma',
              subtitle: 'sita@example.com',
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        indicatorColor: sage,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.pets), label: 'Pets'),
          NavigationDestination(icon: Icon(Icons.event), label: 'Visits'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}