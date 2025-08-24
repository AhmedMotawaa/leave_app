import 'package:flutter/material.dart';

class Buttomlogin extends StatefulWidget {
  const Buttomlogin({required this.text, required this.nextPage, super.key});
  final String? text; // Text to display on the button
  final Widget? nextPage; // The page to navigate to when the button is pressed
  @override
  State<Buttomlogin> createState() => _ButtomloginState();
}

class _ButtomloginState extends State<Buttomlogin> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(
              0xFF00AFB9,
            ), // Set the background color of the button
            fixedSize: Size(312, 40), // Set the size of the button
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    widget.nextPage ??
                    const SizedBox(), // Navigate to the next page or show an empty box if no page is provided
              ),
            );
          },
          child: Text(
            '${widget.text}', // Display the button text
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
