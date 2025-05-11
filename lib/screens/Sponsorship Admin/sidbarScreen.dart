
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/prioritiesScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/sosScreen.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'familiesScreen.dart';

class SidebarScreen extends StatefulWidget {
  @override
  _SidebarScreenState createState() => _SidebarScreenState();
}

class _SidebarScreenState extends State<SidebarScreen> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;
  bool showFamilySubmenu = false;

  final List<Widget> screens = [
    FamiliesScreen(),
    PrioritiesScreen(),
    SOS_Screen(),
    Center(child: Text('التقارير')),
    Center(child: Text('المستخدمين')),
    Center(child: Text('الإعدادات')),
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
              color: ConstColors.darkBlue,//Colors.blueGrey[800],
              child: Column(
                children: [
                  IconButton(
                    icon: Icon(
                      isSidebarExpanded ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        isSidebarExpanded = !isSidebarExpanded;
                      });
                    },
                  ),
                  Expanded(
                    child: ListView(
                      children: [

                        buildSidebarExpandableMenu(
                          title: ConstStrings.theFamilies,
                          icon: Icons.people,
                          isExpanded: showFamilySubmenu,
                          isSidebarExpanded: isSidebarExpanded,
                          onToggle: () {
                            setState(() {
                              showFamilySubmenu = !showFamilySubmenu;
                              selectedIndex = 0;
                            });
                          },
                          subItems: [
                            {
                              'label': ConstStrings.categories,
                              'icon': Icons.people_outline,
                              'onTap': () {
                                print('التصنيفات');
                                setState(() {
                                  selectedIndex = 0;
                                });
                              },
                            },
                            {
                              'label':ConstStrings.priorities,
                              'icon': Icons.people_outline,
                              'onTap': () {
                                print('الأولويات');
                                setState(() {
                                  selectedIndex = 1;

                                });
                              },
                            },
                            {
                              'label': ConstStrings.SOS,
                              'icon': Icons.people_outline,
                              'onTap': () {
                                print('SOS');
                                setState(() {
                                  selectedIndex = 2;
                                });
                              },
                            },
                          ],
                        ),
                        buildMenuItem(ConstStrings.waitingList, 1, Icons.bar_chart),
                        buildMenuItem(ConstStrings.guaranteeRequests, 2, Icons.people),
                        buildMenuItem(ConstStrings.submitSponsorshipRequest, 3, Icons.settings),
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

  // // // Widget buildSidebarExpandableMenu({
  // // //   required String title,
  // // //   required IconData icon,
  // // //   required bool isExpanded,
  // // //   required bool isSidebarExpanded,
  // // //   required VoidCallback onToggle,
  // // //   required List<Map<String, dynamic>> subItems, // {'label', 'icon', 'onTap'}
  // // // }) {
  // // //   return Column(
  // // //     crossAxisAlignment: CrossAxisAlignment.start,
  // // //     children: [
  // // //       Material(
  // // //         color: Colors.transparent,
  // // //         child: InkWell(
  // // //           onTap: onToggle,
  // // //           splashColor: ConstColors.lightBloue.withOpacity(0.3),
  // // //           highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  // // //           child: Container(
  // // //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  // // //             child: Row(
  // // //               children: [
  // // //                 Icon(icon, color: Colors.white),
  // // //                 if (isSidebarExpanded) const SizedBox(width: 12),
  // // //                 if (isSidebarExpanded)
  // // //                   Expanded(
  // // //                     child: Text(
  // // //                       title,
  // // //                       style: const TextStyle(color: Colors.white),
  // // //                       overflow: TextOverflow.ellipsis,
  // // //                     ),
  // // //                   ),
  // // //                 if (isSidebarExpanded)
  // // //                   Icon(
  // // //                     isExpanded ? Icons.expand_less : Icons.expand_more,
  // // //                     color: Colors.white,
  // // //                   ),
  // // //               ],
  // // //             ),
  // // //           ),
  // // //         ),
  // // //       ),
  // // //
  // // //       if (isExpanded)
  // // //         Column(
  // // //           children: subItems.map((item) {
  // // //             return Material(
  // // //               color: Colors.transparent,
  // // //               child: InkWell(
  // // //                 onTap: item['onTap'],
  // // //                 splashColor:ConstColors.lightBloue.withOpacity(0.3),
  // // //                 highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  // // //                 child: Container(
  // // //                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
  // // //                   child: Row(
  // // //                     children: [
  // // //                       Icon(item['icon'], color: Colors.white, size: 20),
  // // //                       if (isSidebarExpanded) const SizedBox(width: 12),
  // // //                       if (isSidebarExpanded)
  // // //                         Expanded(
  // // //                           child: Text(
  // // //                             item['label'],
  // // //                             style: const TextStyle(color: Colors.white),
  // // //                             overflow: TextOverflow.ellipsis,
  // // //                           ),
  // // //                         ),
  // // //
  // // //                     ],
  // // //                   ),
  // // //                 ),
  // // //               ),
  // // //             );
  // // //           }).toList(),
  // // //         ),
  // // //     ],
  // // //   );
  // // // }
  // // Widget buildSidebarExpandableMenu({
  // //   required String title,
  // //   required IconData icon,
  // //   required bool isExpanded,
  // //   required bool isSidebarExpanded,
  // //   required VoidCallback onToggle,
  // //   required List<Map<String, dynamic>> subItems,
  // // }) {
  // //   return Column(
  // //     crossAxisAlignment: CrossAxisAlignment.start,
  // //     children: [
  // //       // ✅ العنصر الرئيسي (رأس القائمة)
  // //       Material(
  // //         color: Colors.transparent,
  // //         child: InkWell(
  // //           onTap: onToggle,
  // //           splashColor: ConstColors.lightBloue.withOpacity(0.3),
  // //           highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  // //           child: Container(
  // //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  // //             child: isSidebarExpanded
  // //                 ? Row(
  // //               children: [
  // //                 Icon(icon, color: Colors.white),
  // //                 const SizedBox(width: 12),
  // //                 Expanded(
  // //                   child: Text(
  // //                     title,
  // //                     style: const TextStyle(color: Colors.white),
  // //                     overflow: TextOverflow.ellipsis,
  // //                   ),
  // //                 ),
  // //                 Icon(
  // //                   isExpanded ? Icons.expand_less : Icons.expand_more,
  // //                   color: Colors.white,
  // //                 ),
  // //               ],
  // //             )
  // //                 : Center(child: Icon(icon, color: Colors.white)),
  // //           ),
  // //         ),
  // //       ),
  // //
  // //       // ✅ العناصر الفرعية
  // //       if (isExpanded)
  // //         Column(
  // //           children: subItems.map((item) {
  // //             return Material(
  // //               color: Colors.transparent,
  // //               child: InkWell(
  // //                 onTap: item['onTap'],
  // //                 splashColor: ConstColors.lightBloue.withOpacity(0.3),
  // //                 highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  // //                 child: Container(
  // //                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
  // //                   child: isSidebarExpanded
  // //                       ? Row(
  // //                     children: [
  // //                       Icon(item['icon'], color: Colors.white, size: 20),
  // //                       const SizedBox(width: 12),
  // //                       Expanded(
  // //                         child: Text(
  // //                           item['label'],
  // //                           style: const TextStyle(color: Colors.white),
  // //                           overflow: TextOverflow.ellipsis,
  // //                         ),
  // //                       ),
  // //                     ],
  // //                   )
  // //                       : Center(child: Icon(item['icon'], color: Colors.white, size: 20)),
  // //                 ),
  // //               ),
  // //             );
  // //           }).toList(),
  // //         ),
  // //     ],
  // //   );
  // // }
  // Widget buildSidebarExpandableMenu({
  //   required String title,
  //   required IconData icon,
  //   required bool isExpanded,
  //   required bool isSidebarExpanded,
  //   required VoidCallback onToggle,
  //   required List<Map<String, dynamic>> subItems,
  // }) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       // ✅ العنصر الرئيسي (زر التوسيع)
  //       Material(
  //         color: Colors.transparent,
  //         child: InkWell(
  //           onTap: onToggle,
  //           splashColor: ConstColors.lightBloue.withOpacity(0.3),
  //           highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  //           child: Container(
  //             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  //             child: LayoutBuilder(
  //               builder: (context, constraints) {
  //                 final isNarrow = constraints.maxWidth < 100;
  //
  //                 return Row(
  //                   children: [
  //                     Icon(icon, color: Colors.white),
  //                     if (!isNarrow) const SizedBox(width: 12),
  //                     if (!isNarrow)
  //                       Expanded(
  //                         child: Text(
  //                           title,
  //                           style: const TextStyle(color: Colors.white),
  //                           overflow: TextOverflow.ellipsis,
  //                         ),
  //                       ),
  //                     if (!isNarrow)
  //                       Icon(
  //                         isExpanded ? Icons.expand_less : Icons.expand_more,
  //                         color: Colors.white,
  //                       ),
  //                   ],
  //                 );
  //               },
  //             ),
  //           ),
  //         ),
  //       ),
  //
  //       // ✅ العناصر الفرعية
  //       if (isExpanded)
  //         Column(
  //           children: subItems.map((item) {
  //             return Material(
  //               color: Colors.transparent,
  //               child: InkWell(
  //                 onTap: item['onTap'],
  //                 splashColor: ConstColors.lightBloue.withOpacity(0.3),
  //                 highlightColor: ConstColors.lightBloue.withOpacity(0.1),
  //                 child: Container(
  //                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
  //                   child: LayoutBuilder(
  //                     builder: (context, constraints) {
  //                       final isNarrow = constraints.maxWidth < 100;
  //
  //                       return Row(
  //                         children: [
  //                           Icon(item['icon'], color: Colors.white, size: 20),
  //                           if (!isNarrow) const SizedBox(width: 12),
  //                           if (!isNarrow)
  //                             Expanded(
  //                               child: Text(
  //                                 item['label'],
  //                                 style: const TextStyle(color: Colors.white),
  //                                 overflow: TextOverflow.ellipsis,
  //                               ),
  //                             ),
  //                         ],
  //                       );
  //                     },
  //                   ),
  //                 ),
  //               ),
  //             );
  //           }).toList(),
  //         ),
  //     ],
  //   );
  // }
  Widget buildSidebarExpandableMenu({
    required String title,
    required IconData icon,
    required bool isExpanded,
    required bool isSidebarExpanded,
    required VoidCallback onToggle,
    required List<Map<String, dynamic>> subItems,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onToggle,
            splashColor: ConstColors.lightBloue.withOpacity(0.3),
            highlightColor: ConstColors.lightBloue.withOpacity(0.1),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 200;

                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: isNarrow
                      ? Center(child: Icon(icon, color: Colors.white))
                      : Row(
                    children: [
                      Icon(icon, color: Colors.white),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(color: Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        isExpanded ? Icons.expand_less : Icons.expand_more,
                        color: Colors.white,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        // ✅ العناصر الفرعية
        if (isExpanded)
          Column(
            children: subItems.map((item) {
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: item['onTap'],
                  splashColor: ConstColors.lightBloue.withOpacity(0.3),
                  highlightColor: ConstColors.lightBloue.withOpacity(0.1),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isNarrow = constraints.maxWidth < 200;

                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                        child: isNarrow
                            ? Center(child: Icon(item['icon'], color: Colors.white, size: 20))
                            : Row(
                          children: [
                            Icon(item['icon'], color: Colors.white, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item['label'],
                                style: const TextStyle(color: Colors.white),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  // Widget buildMenuItem(String title, int index, IconData icon) {
  //   return Material(
  //     color: selectedIndex == index ? ConstColors.darkBlue : Colors.transparent,
  //     child: InkWell(
  //       onTap: () {
  //         setState(() {
  //           selectedIndex = index;
  //         });
  //       },
  //       splashColor: ConstColors.lightBloue.withOpacity(0.3), // لون الومضة
  //       highlightColor: ConstColors.lightBloue.withOpacity(0.1), // ظل خفيف وقت الضغط
  //       child: Container(
  //         padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
  //         child: Row(
  //           children: [
  //             Icon(icon, color: Colors.white),
  //             if (isSidebarExpanded)
  //               SizedBox(width: 12),
  //             if (isSidebarExpanded)
  //               Text(
  //                 title,
  //                 style: TextStyle(color: Colors.white),
  //               ),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  Widget buildMenuItem(String title, int index, IconData icon) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 100;

        return Material(
          color: selectedIndex == index ? ConstColors.darkBlue : Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            splashColor: ConstColors.lightBloue.withOpacity(0.3),
            highlightColor: ConstColors.lightBloue.withOpacity(0.1),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: isNarrow
                  ? Center(child: Icon(icon, color: Colors.white))
                  : Row(
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(color: Colors.white),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

}

