import 'package:flutter/material.dart';
import 'package:leave_app/Pages/applyLeave.dart';
import 'package:leave_app/Pages/homepage.dart';
import 'package:leave_app/Pages/leaveStatus.dart';

class Customnavigationbar extends StatefulWidget {
  const Customnavigationbar({super.key});

  @override
  State<Customnavigationbar> createState() => _CustomnavigationbarState();
}

class _CustomnavigationbarState extends State<Customnavigationbar> {
  int selectedIndex = 0;
  final List<Widget> screens = [Homepage(), Applyleave(), Leavestatus()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        selectedIndex: selectedIndex,
        onDestinationSelected: (selectedIndex) =>
            setState(() => this.selectedIndex = selectedIndex),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: Color(0xfff2E86AB)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.add, color: Color(0xfff2E86AB)),
            label: 'apply leave',
          ),
          NavigationDestination(
            icon: Icon(Icons.checklist_rtl_rounded, color: Color(0xfff2E86AB)),
            label: 'Leave Status',
          ),
        ],
      ),
    );
  }
}



// bottomNavigationBar: BottomNavigationBar(
//         // backgroundColor:
//         //     Colors.transparent, // خليها شفاف عشان ياخد لون الكونتينر
//         elevation: 0,
//         iconSize: 28,
//         selectedFontSize: 10,
//         selectedItemColor: Colors.black,
//         unselectedItemColor: Colors.grey,
//         showSelectedLabels: false,
//         currentIndex: currentIndex,
//         //backgroundColor: Colors.amberAccent,
//         onTap: (int newIndex) {
//           setState(() {
//             currentIndex = newIndex;
//           });
//         },

//         items: const [
//           BottomNavigationBarItem(
//             label: 'home',
//             icon: Icon(
//               Icons.home,
//             ),
//           ),
//           BottomNavigationBarItem(
//             label: 'grid_view',
//             icon: Icon(
//               Icons.grid_view,
//             ),
//           ),
//           BottomNavigationBarItem(
//             label: 'groups_2',
//             icon: Icon(
//               Icons.groups_2,
//             ),
//           ),
//           BottomNavigationBarItem(
//             label: 'account_circle',
//             icon: Icon(
//               Icons.account_circle,
//             ),
//           ),
//         ],
//       ),







//  bottomNavigationBar: NavigationBar(
        
//         backgroundColor: Colors.white,
//         selectedIndex: selectedIndex,
//         onDestinationSelected: (selectedIndex) =>
//             setState(() => this.selectedIndex = selectedIndex),
//         destinations: [
//           NavigationDestination(
            
//             icon: Icon(Icons.home_outlined, color: Color(0xfff2E86AB)),
//             label: 'Home',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.add, color: Color(0xfff2E86AB)),
//             label: 'apply leave',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.checklist_rtl_rounded, color: Color(0xfff2E86AB)),
//             label: 'Leave Status',
//           ),