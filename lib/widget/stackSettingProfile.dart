import 'package:flutter/material.dart';
import 'package:leave_app/Pages/notifications.dart';
import 'package:leave_app/Pages/settings.dart';
import 'package:leave_app/widget/customPushCircleAvatar.dart';

class stackSettingProfile extends StatelessWidget {
  const stackSettingProfile({required this.pageName, super.key});
  final String? pageName; // Text to display on the button

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 45),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          customPushCircleAvatar(radius: 20,),

          Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 45),
              child: Text(
                '$pageName',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const notifications(),
                    ),
                  ); // Navigate to a new page or show an empty box
                },
                icon: Icon(Icons.notifications),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const settings()),
                  ); // Navigate to a new page or show an empty box
                },
                icon: Icon(Icons.settings),
              ),
            ],
          ),
        ],
      ),
    );
  }

}