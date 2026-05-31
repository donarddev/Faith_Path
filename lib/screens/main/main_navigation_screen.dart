import 'package:flutter/material.dart';
import 'package:faith_path/screens/home/home_screen.dart';
import 'package:faith_path/screens/journal/journal_screen.dart';
import 'package:faith_path/screens/prayers/prayers_screen.dart';
import 'package:faith_path/screens/profile/profile_screen.dart';
import 'package:faith_path/screens/rosary/rosary_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    PrayersScreen(),
    RosaryScreen(),
    JournalScreen(),
    ProfileScreen(),
  ];

  void switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.church_outlined), activeIcon: Icon(Icons.church), label: 'Prayers'),
          BottomNavigationBarItem(icon: Icon(Icons.radio_button_checked_outlined), activeIcon: Icon(Icons.radio_button_checked), label: 'Rosary'),
          BottomNavigationBarItem(icon: Icon(Icons.book_outlined), activeIcon: Icon(Icons.book), label: 'Journal'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
