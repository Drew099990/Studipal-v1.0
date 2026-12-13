import 'package:flutter/material.dart';
import 'package:studipal/screens/quiz.dart';
import 'package:studipal/screens/home.dart';
import 'package:studipal/screens/search.dart';
import 'package:studipal/screens/settings.dart';
import 'package:studipal/screens/talktodocuments/talk.dart';
import 'package:hive_flutter/hive_flutter.dart';
import "package:firebase_core/firebase_core.dart";

import "firebase_options.dart";

import 'package:studipal/services/subscription_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.openBox("theme");
  await SubscriptionService.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();

    final themeBox = Hive.box("theme");

    // First run: seed the box with a default value.
    if (themeBox.isEmpty) {
      themeBox.put("dark", false);
    }
  }

  final List<Widget> _chosen = [Home(), Search(), Quiz(), Talk(), Settings()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _chosen[_currentIndex],
        bottomNavigationBar: ValueListenableBuilder(
          valueListenable: Hive.box("theme").listenable(),
          builder: (context, Box box, _) {
            final bool darkMode = box.get("dark", defaultValue: false);

            return BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
                // You can also navigate or switch pages here
              },
              type: BottomNavigationBarType
                  .fixed, // Important when you have 5 items
              selectedItemColor: const Color.fromARGB(255, 105, 156, 197),
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: true,
              backgroundColor: darkMode
                  ? const Color.fromARGB(199, 2, 8, 31)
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
                  label: "Quizzes",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.smart_toy_outlined), // or Icons.auto_awesome
                  activeIcon: Icon(Icons.smart_toy),
                  label: "Talk to Documents",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings_outlined),
                  activeIcon: Icon(Icons.settings),
                  label: "Settings",
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
