import 'package:flutter/material.dart';
import 'package:studipal/screens/home.dart';
import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:studipal/screens/search.dart';
import 'package:studipal/screens/settings.dart';
import 'package:studipal/screens/summary.dart';
import 'package:studipal/screens/talk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  List<Widget> _Chosen = [Home(), Search(), Summary(), Talk(), Settings()];

  @override
  Widget build(BuildContext context) {
    bool darkMode = false;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _Chosen[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            // You can also navigate or switch pages here
          },
          type:
              BottomNavigationBarType.fixed, // Important when you have 5 items
          selectedItemColor: const Color.fromARGB(255, 105, 156, 197),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          backgroundColor: darkMode
              ? const Color.fromARGB(213, 0, 0, 0)
              : Colors.white70,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              activeIcon: Icon(Icons.analytics),
              label: "Summary",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.smart_toy_outlined), // or Icons.auto_awesome
              activeIcon: Icon(Icons.smart_toy),
              label: "Talk to Pdf",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }
}
