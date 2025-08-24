import 'package:flutter/material.dart';
import 'package:leave_app/Pages/loginPage.dart';
import 'package:leave_app/Pages/start_LoginPage.dart';

class Buttomlogin extends StatefulWidget {
  const Buttomlogin({super.key});

  @override
  State<Buttomlogin> createState() => _ButtomloginState();
}

class _ButtomloginState extends State<Buttomlogin> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => Loginpage()));
      },
       child:  Text('Login',),),],
    );
  }
}
