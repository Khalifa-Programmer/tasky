import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky/screens/completed_tasks_screen.dart';
import 'package:tasky/screens/home_screen.dart';
import 'package:tasky/screens/profile_screen.dart';
import 'package:tasky/screens/to_do_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  //int _selectedIndex = 0;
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
        bottomNavigationBar: SizedBox(
        height: 60,
        child: BottomNavigationBar(
          currentIndex: _screens.indexOf(_currentScreen),
          onTap: (int? index) {
            // Handle navigation tap
            // You can use a state management solution to update the body based on the selected index
            setState(() {
            /*if (index == 0) {
              // Navigate to Home Screen
                _currentScreen = HomeScreen();
            } else if (index == 1) {
              // Navigate to To Do Screen
                _currentScreen = ToDoScreen();
            } else if (index == 2) {
              // Navigate to Completed Screen
                _currentScreen = CompletedTasksScreen();
            } else if (index == 3) {
              // Navigate to Profile Screen
                _currentScreen = ProfileScreen();
            }*/
              _currentScreen = _screens[index ?? 0];
            });
          },
          backgroundColor: Color(0xFF181818),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          items: [
            /*BottomNavigationBarItem(
              icon: SvgPicture.asset("assets/images/home.svg",
              colorFilter: ColorFilter.mode(
              _currentScreen == HomeScreen() ? Colors.green : Colors.white, BlendMode.srcIn),),
              label: 'Home',
            ),*/
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.task_sharp),
              label: 'To Do',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.task_alt),
              label: 'Completed',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
      body: /*_selectedIndex == 0 ? 
            HomeScreen() : 
            Container()*/ _currentScreen,
    );
  }
}