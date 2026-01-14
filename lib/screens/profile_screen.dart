import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? name;
  bool isDarkMode = false;
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  void _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    // Load profile data from SharedPreferences
    setState(() {
      name = prefs.getString('fullName') ?? '';
      isDarkMode = prefs.getBool('isDarkMode') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Text('Profile Screen', style: TextStyle(fontSize: 24)),
        ),
        SizedBox(height: 8),
        Center(
          child: Column(
            children: [
              Stack(
                // in one of the children widgets
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.transparent,
                    backgroundImage: AssetImage("assets/images/person.png"),
                  ),
                  // multiple children widgets
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // Handle camera icon tap
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          size: 20,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                name ?? 'Guest User',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),

              Text(
                "One task at a time. One step closer.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(right: 220),
                child: Text(
                  "Profile Info",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 24),
              //---- user details - dark mode switch - logout button ----
              ListTile(
                contentPadding: EdgeInsets.only(left: 5, right: 5),
                leading: Icon(Icons.person_outline_sharp),
                trailing: Icon(Icons.arrow_forward_ios, size: 25),
                title: Text('User Details' , style: TextStyle(fontWeight: FontWeight.bold),),
                onTap: () {
                  // Navigate to User Details Screen
                },
              ),
                Divider(
                indent: 16, 
                endIndent: 16 , 
                thickness: 1,
                color: Colors.grey, ),
              ListTile(
                contentPadding: EdgeInsets.only(left: 5, right: 5),
                leading: Icon(Icons.dark_mode_outlined),
                trailing: Switch(
                  value: isDarkMode,
                  onChanged: (bool newValue) async {
                    final prefs = await SharedPreferences.getInstance();
                    setState(() {
                      isDarkMode = newValue;
                    });
                    await prefs.setBool('isDarkMode', newValue);
                  },
                ),
                title: Text('Dark Mode' , style: TextStyle(fontWeight: FontWeight.bold),),
              ),
              Divider(
                indent: 16, 
                endIndent: 16 , 
                thickness: 1,
                color: Colors.grey, ),
              ListTile(
                contentPadding: EdgeInsets.only(left: 5, right: 5),
                leading: Icon(Icons.logout_rounded),
                trailing: Icon(Icons.arrow_forward_outlined, size: 25),
                title: Text('Logout' , style: TextStyle(fontWeight: FontWeight.bold),),
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.clear();
                  Navigator.of(context).pushReplacementNamed('/login');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
