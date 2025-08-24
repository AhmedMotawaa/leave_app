import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:leave_app/widget/stackSettingProfile.dart';

class Leavestatus extends StatelessWidget {
  const Leavestatus({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                color: Color(0xfff00AFB9),
                width: MediaQuery.of(context).size.width,
                height: 120,
                child: SvgPicture.asset('assets/images/apply&statNavbar.svg'),
              ),
              stackSettingProfile(pageName: 'leave Status'),
            ],
          ),
        ],
      ),
    );
  }
}
