
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/GetAllFamilies%20cubit/GetAllFamilies_cubit.dart';
import 'package:kccd_web/bloc/getStationeryItems%20cubit/getStationeryItems_cubit.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminPrioritiesScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminSosScreen.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../bloc/GetAllCoupons cubit/GetAllCoupons_cubit.dart';
import '../../bloc/GetAllShops cubit/GetAllShops_cubit.dart';
import '../../bloc/GetAllSponsorshipRequests cubit/GetAllSponsorshipRequests_cubit.dart';
import '../../bloc/GetAllSponsorshipTasks cubit/GetAllSponsorshipTasks_cubit.dart';
import '../../bloc/GetAllVolunteers cubit/GetAllVolunteers_cubit.dart';
import '../../bloc/GetCheckList cubit/GetCheckList_cubit.dart';
import '../../bloc/GetMyCreatedTasks cubit/GetMyCreatedTasks_cubit.dart';
import '../../component/components.dart';


import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../Volunteer Admin/VolunteerAdminTasksVolunteerScreen.dart';
import 'SponsorshipAdminChecklistScreen.dart';
import 'SponsorshipAdminClothingAndShoseDistributionsRecordsScreen.dart';
import 'SponsorshipAdminClothingAndShoseInKindDonationsScreen.dart';
import 'SponsorshipAdminClothingAndShoseDistributionsScreen.dart';
import 'SponsorshipAdminFamiliesScreen.dart';
import 'SponsorshipAdminGuaranteeRequestsScreen.dart';
import 'SponsorshipAdminNotificationsScreen.dart';
import 'SponsorshipAdminOtherDistributionsRecordsScreen.dart';
import 'SponsorshipAdminOtherDistributionsScreen.dart';
import 'SponsorshipAdminStationeryDistributionsRecordsScreen.dart';
import 'SponsorshipAdminStationeryDistributionsScreen.dart';
import 'SponsorshipAdminStationeryInKindDonationsScreen.dart';
import 'SponsorshipAdminTasksInspectionRequestsScreen.dart';
import 'SponsorshipAdminTasksVolunteerScreen.dart';
import 'SponsorshipAdminViewVolunteerScreen.dart';

class SponsorshipAdminSidebarScreen extends StatefulWidget {
  @override
  _SponsorshipAdminSidebarScreenState createState() => _SponsorshipAdminSidebarScreenState();
}

class _SponsorshipAdminSidebarScreenState extends State<SponsorshipAdminSidebarScreen> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;
  bool showFamilySubmenu = false;
  bool showInKindDonationsSubmenu = false;
  bool showDistributionsSubmenu = false;
  bool showDistributionRecordsSubmenu = false;

  final List<Widget> screens = [
    BlocProvider(
        create: (context) => GetAllFamiliesCubit(),
        child: SponsorshipAdminFamiliesScreen()),
    SponsorshipAdminPrioritiesScreen(),
    SponsorshipAdminSOS_Screen(),
    BlocProvider(
        create: (context) => GetCheckListCubit(),
        child: SponsorshipAdminChecklistScreen()),
    BlocProvider(
        create: (context) => GetAllSponsorshipRequestsCubit(),
        child: SponsorshipAdminGuaranteeRequestsScreen()),
    MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => GetAllShopsCubit(),),
          BlocProvider(create: (context) => GetAllCouponsCubit(),),


        ],
        child: SponsorshipAdminClothingAndShoseInKindDonationsScreen()
    ),
    MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => getStationeryItemsCubit()..GetStationeryItems(),
          ),
        ],
        child: SponsorshipAdminStationeryInKindDonationsScreen()),
    SponsorshipAdminClothingAndShoseDistributionsScreen(),
    SponsorshipAdminStationeryDistributionsScreen(),
    SponsorshipAdminOtherDistributionsScreen(),
    SponsorshipAdminClothingAndShoseDistributionsRecordsScreen(),
    SponsorshipAdminStationeryDistributionsRecordsScreen(),
    SponsorshipAdminOtherDistributionsRecordsScreen(),
    // BlocProvider(
    //     create: (context) => GetAllVolunteersCubit(),
    //     child: SponsorshipAdminViewVolunteerScreen()),
    SponsorshipAdminViewVolunteerScreen(),
    BlocProvider(
      create:(context) => GetMyCreatedTasksCubit(),
      child:     VolunteerAdminTasksVolunteerScreen(),

    ),
    BlocProvider(
      create: (context) => GetAllSponsorshipTasksCubit(),
        child: SponsorshipAdminTasksInspectionRequestsScreen()),
    SponsorshipAdminNotificationsScreen(),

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
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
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
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      children: [

                        // buildSidebarExpandableMenu(
                        //   title: ConstStrings.theFamilies,
                        //   icon: Icons.people,
                        //   isExpanded: showFamilySubmenu,
                        //   isSidebarExpanded: isSidebarExpanded,
                        //   selectedIndex: selectedIndex,
                        //   onToggle: () {
                        //     setState(() {
                        //       showFamilySubmenu = !showFamilySubmenu;
                        //       // selectedIndex = 0;
                        //     });
                        //   },
                        //   subItems: [
                        //     {
                        //       'label': ConstStrings.categories,
                        //       'icon': Icons.people_outline,
                        //       'index': 0, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         print('التصنيفات');
                        //         setState(() {
                        //           selectedIndex = 0;
                        //         });
                        //       },
                        //     },
                        //     {
                        //       'label':ConstStrings.priorities,
                        //       'icon': Icons.people_outline,
                        //       'index': 1, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         print('الأولويات');
                        //         setState(() {
                        //           selectedIndex = 1;
                        //
                        //         });
                        //       },
                        //     },
                        //     {
                        //       'label': ConstStrings.SOS,
                        //       'icon': Icons.people_outline,
                        //       'index': 2, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         print('SOS');
                        //         setState(() {
                        //           selectedIndex = 2;
                        //         });
                        //       },
                        //     },
                        //   ],
                        // ),
                        buildMenuItem(
                          title:  ConstStrings.theFamilies,
                          selectedIndex: selectedIndex,
                          index: 0,
                          icon:Icons.people ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                        ),
                        buildMenuItem(
                          title:  ConstStrings.waitingList,
                          selectedIndex: selectedIndex,
                          index: 3,
                          icon:Icons.list_alt ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 3;
                            });
                          },
                      ),
                        buildMenuItem(
                            title: ConstStrings.guaranteeRequests,
                            selectedIndex: selectedIndex,
                            index: 4,
                            icon:Icons.insert_drive_file ,
                            onToggle: () {
                              setState(() {
                                selectedIndex = 4;
                              });
                            },
                            // ConstStrings.guaranteeRequests, 2, Icons.people
                        ),

                        buildSidebarExpandableMenu(
                          title: ConstStrings.In_kindDonations,
                          icon: Icons.volunteer_activism_sharp,
                          isExpanded: showInKindDonationsSubmenu,
                          isSidebarExpanded: isSidebarExpanded,
                          selectedIndex: selectedIndex,
                          onToggle: () {
                            setState(() {
                              showInKindDonationsSubmenu = !showInKindDonationsSubmenu;
                              // selectedIndex = 6;
                            });
                          },
                          subItems: [
                            {
                              'label': ConstStrings.ClothingAndShoes,
                              'icon': Icons.checkroom,
                              'index': 5, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 5;
                                });
                              },
                            },
                            {
                              'label':ConstStrings.Stationery,
                              'icon': Icons.menu_book,
                              'index': 6, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 6;

                                });
                              },
                            },

                          ],
                        ),
                        buildSidebarExpandableMenu(
                          title: ConstStrings.Distributions,
                          icon: Icons.volunteer_activism_outlined,
                          isExpanded: showDistributionsSubmenu,
                          isSidebarExpanded: isSidebarExpanded,
                          selectedIndex: selectedIndex,
                          onToggle: () {
                            setState(() {
                              showDistributionsSubmenu = !showDistributionsSubmenu;
                              // selectedIndex = 6;
                            });
                          },
                          subItems: [
                            {
                              'label': ConstStrings.ClothingAndShoes,
                              'icon': Icons.checkroom,
                              'index': 7, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 7;
                                });
                              },
                            },
                            {
                              'label':ConstStrings.Stationery,
                              'icon': Icons.menu_book,
                              'index': 8, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 8;

                                });
                              },
                            },
                            {
                              'label':ConstStrings.Other,
                              'icon': Icons.info_outline,
                              'index': 9, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 9;

                                });
                              },
                            },

                          ],
                        ),
                        buildSidebarExpandableMenu(
                          title: ConstStrings.DistributionRecords,
                          icon: Icons.file_copy_outlined,
                          isExpanded: showDistributionRecordsSubmenu,
                          isSidebarExpanded: isSidebarExpanded,
                          selectedIndex: selectedIndex,
                          onToggle: () {
                            setState(() {
                              showDistributionRecordsSubmenu = !showDistributionRecordsSubmenu;
                              // selectedIndex = 6;
                            });
                          },
                          subItems: [
                            {
                              'label': ConstStrings.ClothingAndShoes,
                              'icon': Icons.checkroom,
                              'index': 10, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 10;
                                });
                              },
                            },
                            {
                              'label':ConstStrings.Stationery,
                              'icon': Icons.menu_book,
                              'index': 11, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 11;

                                });
                              },
                            },
                            {
                              'label':ConstStrings.Other,
                              'icon': Icons.info_outline,
                              'index': 12, // أضيفي هذا

                              'onTap': () {
                                setState(() {
                                  selectedIndex = 12;

                                });
                              },
                            },

                          ],
                        ),
                        buildMenuItem(
                          title: ConstStrings.volunteers,
                          selectedIndex: selectedIndex,
                          index: 13,
                          icon:Icons.people_alt ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 13;
                            });
                          },
                          // ConstStrings.guaranteeRequests, 2, Icons.people
                        ),
                        buildMenuItem(
                          title: ConstStrings.VolunteerTasks,
                          selectedIndex: selectedIndex,
                          index: 14,
                          icon:Icons.task_outlined ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 14;
                            });
                          },
                          // ConstStrings.guaranteeRequests, 2, Icons.people
                        ),
                        buildMenuItem(
                          title: ' مهام طلبات الكشف',
                          selectedIndex: selectedIndex,
                          index: 15,
                          icon:Icons.task ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 15;
                            });
                          },
                          // ConstStrings.guaranteeRequests, 2, Icons.people
                        ),
                        // buildMenuItem(
                        //   title: 'التنبيهات',
                        //   selectedIndex: selectedIndex,
                        //   index: 16,
                        //   icon:Icons.alarm_on ,
                        //   onToggle: () {
                        //     setState(() {
                        //       selectedIndex = 16;
                        //     });
                        //   },
                        //   // ConstStrings.guaranteeRequests, 2, Icons.people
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

