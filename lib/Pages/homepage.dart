import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:leave_app/widget/customGridView.dart';
import 'package:leave_app/widget/customPushCircleAvatar.dart';
import 'package:leave_app/widget/stackSettingProfile.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 289,
                  child: SvgPicture.asset('assets/images/homeNavbar.svg'),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //height: MediaQuery.of(context).size.width,
                  child: stackSettingProfile(pageName: 'Home'),
                ),
                Column(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 100),
                        child: customPushCircleAvatar(
                          radius:
                              30, // Set the desired radius for the CircleAvatar
                        ),
                      ),
                      //  Image.asset(
                      //   'assets/images/profile.png',
                      //   width: 70,
                      //   height: 250,
                      // ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 175),
                  child: Center(
                    child: Text(
                      'Welcome back, ',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 200),
                  child: Center(
                    child: Text(
                      'Ahmed Motawaa ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                //customCircleAvatar(),
                // Positioned(
                //   left: 24,
                //   top: 100,
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(
                //         'Dashboard',
                //         style: TextStyle(
                //           color: Colors.white,
                //           fontSize: 24,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       SizedBox(height: 4),
                //       Text(
                //         'Welcome to your leave app',
                //         style: TextStyle(color: Colors.white70, fontSize: 16),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Text(
                    'Dashboard',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            customGridView(),
          ],
        ),
      ),
    );
  }
}
