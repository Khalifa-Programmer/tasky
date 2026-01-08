// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasky/screens/home_screen.dart';
import 'package:tasky/screens/main_screen.dart';

class WelcomeScreen extends StatelessWidget {

  WelcomeScreen({super.key});

  final TextEditingController fullNameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF181810),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(
                        image: AssetImage("assets/images/Vector.png"),
                        width: 28,
                        height: 28,
                      ),
                      SizedBox(width: 16),
                      Text(
                        'Tasky',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Welcome To Tasky',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 24,
                        ),
                      ),
                      SizedBox(width: 8),
                      SvgPicture.asset(
                        "assets/images/hi.svg",
                        width: 24,
                        height: 24,
                      ),
                      /*Image(
                          image: AssetImage("assets/images/hi.png"),
                          width: 24,
                          height: 24,
                        ),*/
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your productivity journey starts here.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  SvgPicture.asset(
                    "assets/images/pana.svg",
                    width: 215,
                    height: 200,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24),
                        Text(
                          'Full Name',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        // use text field in case use without form validation
                        // use TextFormField in case use with form validation
                        TextFormField(
                          controller: fullNameController,
                          decoration: InputDecoration(
                            hintText: 'e.g. Sarah Khalid',
                            hintStyle: TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: Color(0xFF2C2C2C),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                          ),
                          style: TextStyle(color: Colors.white),
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your full name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async{
                      // Navigate to the next screen with send full name to HomeScreen  
                      if (_formKey.currentState?.validate() ?? false) {
                        final pref = await SharedPreferences.getInstance();
                        await pref.setString('fullName', fullNameController.text);
                        // persist data using shared preferences
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainScreen()));     
                        // push accept return perviouse screen - pushReplacement to prevent go back to welcome screen
                            //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(fullName: fullNameController.text)));     

                      }
                      else{
                          // Show a snackbar or dialog to inform the user to enter their name
                        /*ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Please enter your full name')),
                        );*/
                        return;
                      }
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );*/
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      //padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      fixedSize: Size(MediaQuery.of(context).size.width - 32, 40)
                    ),
                    child: Text(
                      "Let’s Get Started",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                
                      ],
                    ),
                  ),
                  ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
