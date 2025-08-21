import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'AlertsScreenLibrary.dart';
import 'BookingRequestsScreen.dart';
import 'LibraryAdminLibrarySections.dart';
import 'SubscribersScreen.dart';
import 'SubscriptionRequestsScreen.dart';


class LibraryAdminhomescreen extends StatefulWidget {
  const LibraryAdminhomescreen({Key? key}) : super(key: key);

  @override
  State<LibraryAdminhomescreen> createState() => _LibraryAdminhomescreenState();
}

class _LibraryAdminhomescreenState extends State<LibraryAdminhomescreen> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;
  bool _showDialogOnce = false;
  bool showCourseSubmenu = false;

  final List<Widget> screens = [
    LibrarySectionsScreen(),
    SubscriptionRequestsScreen(),
    SubscribersScreen(),
    BookingRequestsScreen(),
    AlertsScreen()
  ];





  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Row(
          children: [
            AnimatedContainer(
              duration: 400.ms,
              width: isSidebarExpanded ? 250 : 70,
              curve: Curves.easeInOut,
              color: ConstColors.darkBlue,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        icon: Icon(
                          isSidebarExpanded
                              ? Icons.arrow_back_ios
                              : Icons.arrow_forward_ios,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            isSidebarExpanded = !isSidebarExpanded;
                          });
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      children: [
                        buildMenuItem(
                          title: " الأقسام",
                          selectedIndex: selectedIndex,
                          index: 0,
                          icon: Icons.menu_book,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                        ),

                        buildSidebarExpandableMenu(
                          title: " الاشتراكات",
                          icon: Icons.bookmark_add,
                          isExpanded: showCourseSubmenu,
                          isSidebarExpanded: isSidebarExpanded,
                          selectedIndex: selectedIndex,
                          onToggle: () {
                            setState(() {
                              showCourseSubmenu = !showCourseSubmenu;
                            });
                          },
                          subItems: [
                            {
                              'label': "طلبات الاشتراك",
                              'icon': Icons.bookmark,
                              'index': 1, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 1;
                                });
                              },
                            },
                            {
                              'label': "المشتركين",
                              'icon': Icons.group,
                              'index': 2, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 2;
                                });
                              },
                            },
                          ],
                        ),
                        buildMenuItem(
                          title:" الكتب المستعارة ",
                          selectedIndex: selectedIndex,
                          index: 3,
                          icon: Icons.book_outlined,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 3;
                            });
                          },
                        ),
                        buildMenuItem(
                          title:" التنبيهات ",
                          selectedIndex: selectedIndex,
                          index: 4,
                          icon: Icons.alarm,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 4;
                            });
                          },
                        ),
                        // buildSidebarExpandableMenu(
                        //   title: "الدورات",
                        //   icon: Icons.menu_book,
                        //   isExpanded: showCourseSubmenu,
                        //   isSidebarExpanded: isSidebarExpanded,
                        //   onToggle: () {
                        //     setState(() {
                        //       showCourseSubmenu = !showCourseSubmenu;
                        //     });
                        //   },
                        //   // subItems: [
                        //   //   {
                        //   //     'label': "دورات الكفالة",
                        //   //     'icon': Icons.bookmark,
                        //   //     'onTap': () {
                        //   //       setState(() {
                        //   //         selectedIndex = 3;
                        //   //       });
                        //   //     },
                        //   //   },
                        //   //   {
                        //   //     'label': "دورات الكبار",
                        //   //     'icon': Icons.group,
                        //   //     'onTap': () {
                        //   //       setState(() {
                        //   //         selectedIndex = 4;
                        //   //       });
                        //   //     },
                        //   //   },
                        //   //   {
                        //   //     'label': "دورات الصغار",
                        //   //     'icon': Icons.child_care,
                        //   //     'onTap': () {
                        //   //       setState(() {
                        //   //         selectedIndex = 5;
                        //   //       });
                        //   //     },
                        //   //   },
                        //   // ],
                        // ),


                      ],
                    ),
                  ),
                ],
              ).animate().slideX(begin: -1, duration: 600.ms),
            ),
            Expanded(
              child: screens[selectedIndex]
                  .animate()
                  .fade(duration: 500.ms)
                  .slideY(begin: 0.05),
            ),
          ],
        ),
      ),
    );
  }
}