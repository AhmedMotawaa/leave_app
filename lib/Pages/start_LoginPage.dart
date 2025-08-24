import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:leave_app/Pages/loginPage.dart';
import 'package:leave_app/widget/StackStart_Login.dart';
import 'package:leave_app/widget/customButtomLogin.dart';

class start_LoginPage extends StatelessWidget {
  const start_LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            StackStart_Login(),

            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Stack(
                children: [
                  SvgPicture.asset('assets/images/message.svg'),
                  Padding(
                    padding: const EdgeInsets.only(left: 50, top: 30),
                    child: Text(
                      '              Hey, youre back!\nTime to plan some quality time off!',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: Buttomlogin(
                text: 'Let’s go!', // Text to display on the button
                nextPage: Loginpage(),
              ), // The page to navigate to when the button is pressed
            ),
          ],
        ),
      ),
    );
  }
}
