import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class StackStart_Login extends StatelessWidget {
  const StackStart_Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 395,
              height: 385,
              child: SvgPicture.asset('assets/images/loginNavbar.svg'),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 280),
                child: SvgPicture.asset('assets/images/LogoLogin.svg'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
