import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:leave_app/Pages/profile.dart';

class customPushCircleAvatar extends StatelessWidget {
  const customPushCircleAvatar({required this.radius ,super.key});
final double radius ; // Default radius for the CircleAvatar
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const profileAvatar(),
            ),
          ); // Navigate to a new page or show an empty box
        },
        child: CircleAvatar(
          radius: radius, // Set the desired radius for the CircleAvatar
          child: SvgPicture.asset('assets/images/LogoLogin.svg'),
        ),
      ),
    );
  }
}
