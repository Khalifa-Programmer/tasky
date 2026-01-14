import 'package:flutter/material.dart';
import 'package:tasky/screens/completed_tasks_screen.dart';
import 'package:tasky/screens/home_screen.dart';
import 'package:tasky/screens/profile_screen.dart';
import 'package:tasky/screens/to_do_screen.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    ToDoScreen(),
    CompletedTasksScreen(),
    ProfileScreen(),
  ];
  Widget _currentScreen = HomeScreen();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
        bottomNavigationBar: CurvedNavigationBar(
          index: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
              _currentScreen = _screens[index];
            });
          },
          height: 70,
          
          backgroundColor: Colors.transparent,
          color: Color.fromARGB(255, 54, 54, 65),
          buttonBackgroundColor: Colors.green,
          animationDuration: Duration(milliseconds: 350),
          animationCurve: Curves.easeOutCubic,
          items: [
            CurvedNavigationBarItem(child: Icon(Icons.home), label: 'Home'),
            CurvedNavigationBarItem(child: Icon(Icons.task_sharp), label: 'To Do'),
            CurvedNavigationBarItem(child: Icon(Icons.task_alt), label: 'Completed'),
            CurvedNavigationBarItem(child: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      body: /*_selectedIndex == 0 ? 
            HomeScreen() : 
            Container()*/ SafeArea(child: _currentScreen),
    );
  }
}