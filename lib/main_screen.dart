import 'package:flutter/material.dart';
import 'package:untitled/home_screen/home_screen.dart';

import 'profile/profile.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  final screens = [
    HomeScreen(),
    Text('Home', style: TextStyle(fontSize: 40)),
    HomeScreen(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: screens[index],
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: Colors.blue.shade100,
          labelTextStyle: MaterialStateProperty.all(TextStyle(fontSize: 14, fontWeight: FontWeight.w500))
        ),
        child: NavigationBar(
          height: 60,
          backgroundColor: Colors.grey,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          selectedIndex: index,
          animationDuration: Duration(seconds: 1),
          onDestinationSelected: (index) =>
                setState(() => this.index = index),
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home, color: Colors.orange),
              label: 'home',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite, color: Colors.orange),
              label: 'favorite',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart, color: Colors.orange),
              label: 'shopping_cart',
            ),
            NavigationDestination(
              icon: Icon(Icons.person, color: Colors.orange),
              label: 'profile',
            ),
          ]
        )
      )
    );
  }
}
