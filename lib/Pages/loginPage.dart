import 'package:flutter/material.dart';
import 'package:leave_app/widget/StackStart_Login.dart';
import 'package:leave_app/widget/customButtomLogin.dart';
import 'package:leave_app/widget/customNavigationBar.dart';
import 'package:leave_app/widget/customTextField.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset:
      //     false, // Prevents the keyboard from resizing the screen
      body: SingleChildScrollView(
        child: Column(
          children: [
            StackStart_Login(),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(right: 200),
              child: Text(
                'Welcome back!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 13),
            customTextField(),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Buttomlogin(
                text: 'Sign In', // Text to display on the button
                nextPage:
                    Customnavigationbar(), // The page to navigate to when the button is pressed
              ),
            ),
          ],
        ),
      ),
    );
  }
}
