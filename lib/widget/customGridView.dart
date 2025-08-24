import 'package:flutter/material.dart';

class customGridView extends StatelessWidget {
  customGridView({super.key});
  final List<Map<String, dynamic>> Dashboard_leave = [
    {
      'icon': Icons.calendar_month_outlined,
      'leave days big': '07',
      'leave days small': '/14',
      'leave type': 'Annual',
    },
    {
      'icon': Icons.medical_services,
      'leave days big': '10',
      'leave days small': '/14',
      'leave type': 'Medical',
    },
    {
      'icon': Icons.local_hospital,
      'leave days big': '40',
      'leave days small': '/60',
      'leave type': 'Hospitalizat',
    },
    {
      'icon': Icons.heart_broken,
      'leave days big': '03',
      'leave days small': '/03',
      'leave type': 'Compassio',
    },
    {
      'icon': Icons.pregnant_woman_sharp,
      'leave days big': '05',
      'leave days small': '/05',
      'leave type': 'Marriage',
    },
    {
      'icon': Icons.pregnant_woman_sharp,
      'leave days big': '60',
      'leave days small': '/60',
      'leave type': 'Maternity',
    },
    {
      'icon': Icons.sticky_note_2_outlined,
      'leave days big': '01',
      'leave days small': '/01',
      'leave type': 'Replaceme',
    },
    {
      'icon': Icons.sick_outlined,
      'leave days big': '50',
      'leave days small': '/120',
      'leave type': 'sick',
    },
    {
      'icon': Icons.personal_injury_sharp,
      'leave days big': '15',
      'leave days small': '/15',
      'leave type': 'Hajj',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      child: Wrap(
        alignment: WrapAlignment.spaceEvenly,
        children: Dashboard_leave.map((item) {
          return SizedBox(
            width: MediaQuery.of(context).size.width / 3 - 13, // 3 كروت في الصف
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(item['icon'], size: 30, color: Color(0xff999999)),
                    Center(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: item['leave days big'],
                              style: TextStyle(
                                fontSize: 37,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: item['leave days small'],
                              style: TextStyle(
                                fontSize: 17,
                                color: Color(0xff666666),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      item['leave type'],
                      style: TextStyle(
                        color: Color(0xff666666),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class customGridView extends StatelessWidget {
//   customGridView({super.key});
//   final List<Map<String, dynamic>> Dashboard_leave = [
//     {
//       'icon': Icons.calendar_month_outlined,

//       'leave days big': '07',
//       'leave days small': '/14',
//       'leave type': 'Annual',
//     },
//     {
//       'icon': Icons.medical_services,

//       'leave days big': '10',
//       'leave days small': '/14',
//       'leave type': 'Medical',
//     },
//     {
//       'icon': Icons.local_hospital,

//       'leave days big': '40',
//       'leave days small': '/60',
//       'leave type': 'Hospita \n lization',
//     },
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: MediaQuery.of(context).size.height * 0.5,
//       child: GridView.builder(
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: const EdgeInsets.only(left: 8, right: 8),
//             child: Card(
//               elevation: 4,
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Icon(
//                       Dashboard_leave[index]['icon'],
//                       size: 30,
//                       color: Color(0xff999999),
//                     ),
//                     Center(
//                       child: Text.rich(
//                         TextSpan(
//                           children: [
//                             TextSpan(
//                               text: Dashboard_leave[index]['leave days big'],
//                               style: TextStyle(
//                                 fontSize: 37,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             TextSpan(
//                               text: Dashboard_leave[index]['leave days small'],
//                               style: TextStyle(
//                                 fontSize: 17,
//                                 color: Color(0xff666666),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     Text(
//                       Dashboard_leave[index]['leave type'],
//                       style: TextStyle(
//                         color: Color(0xff666666),
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//         itemCount: Dashboard_leave.length,
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3,
//         ),
//       ),
//     );
//   }
// }
