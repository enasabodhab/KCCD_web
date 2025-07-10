// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import '../../component/components.dart';
// import '../../constant/colors.dart';
// import 'AdultsCoursesTabAdmin.dart';
// import 'KafalaCoursesTabAdmin.dart';
// import 'KidsCoursesTabAdmin.dart';
//
//
// class CoursesSidebarScreen extends StatefulWidget {
//   const CoursesSidebarScreen({super.key});
//
//   @override
//   State<CoursesSidebarScreen> createState() => _CoursesSidebarScreenState();
// }
//
// class _CoursesSidebarScreenState extends State<CoursesSidebarScreen> {
//   bool isSidebarExpanded = true;
//   bool showCourseSubmenu = true;
//   int selectedIndex = 0;
//
//   final List<Widget> courseTabs = const [
//     KafalaCoursesTab(),
//     AdultsCoursesTab(),
//     KidsCoursesTab(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         body: Row(
//           children: [
//             AnimatedContainer(
//               duration: 400.ms,
//               width: isSidebarExpanded ? 250 : 70,
//               curve: Curves.easeInOut,
//               color: ConstColors.darkBlue,
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 16.0),
//                     child: Align(
//                       alignment: Alignment.topRight,
//                       child: IconButton(
//                         icon: Icon(
//                           isSidebarExpanded ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
//                           color: Colors.white,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             isSidebarExpanded = !isSidebarExpanded;
//                           });
//                         },
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: ListView(
//                       children: [
//                         buildSidebarExpandableMenu(
//                           title: "الدورات",
//                           icon: Icons.menu_book,
//                           isExpanded: showCourseSubmenu,
//                           isSidebarExpanded: isSidebarExpanded,
//                           onToggle: () {
//                             setState(() {
//                               showCourseSubmenu = !showCourseSubmenu;
//                             });
//                           },
//                           subItems: [
//                             {
//                               'label': "دورات الكفالة",
//                               'icon': Icons.bookmark,
//                               'onTap': () {
//                                 setState(() {
//                                   selectedIndex = 0;
//                                 });
//                               },
//                             },
//                             {
//                               'label': "دورات الكبار",
//                               'icon': Icons.group,
//                               'onTap': () {
//                                 setState(() {
//                                   selectedIndex = 1;
//                                 });
//                               },
//                             },
//                             {
//                               'label': "دورات الصغار",
//                               'icon': Icons.child_care,
//                               'onTap': () {
//                                 setState(() {
//                                   selectedIndex = 2;
//                                 });
//                               },
//                             },
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               child: courseTabs[selectedIndex]
//                   .animate()
//                   .fade(duration: 500.ms)
//                   .slideY(begin: 0.05),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
