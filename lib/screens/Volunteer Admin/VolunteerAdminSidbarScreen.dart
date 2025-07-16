
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminPrioritiesScreen.dart';
import 'package:kccd_web/screens/Sponsorship%20Admin/SponsorshipAdminSosScreen.dart';
import 'package:kccd_web/screens/Volunteer%20Admin/VolunteerAdminRequestsScreen.dart';
import 'package:kccd_web/screens/Volunteer%20Admin/VolunteerAdminViewAllVolunteerScreen.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../bloc/GetAllJoiningRequests cubit/GetAllJoiningRequests_cubit.dart';
import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_cubit.dart';
import '../../bloc/GetAllVolunteers cubit/GetAllVolunteers_cubit.dart';
import '../../bloc/GetMyCreatedTasks cubit/GetMyCreatedTasks_cubit.dart';
import '../../component/components.dart';


import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../Sponsorship Admin/SponsorshipAdminTasksVolunteerScreen.dart';

import 'VolunteerAdminRequestsScreen.dart';
import 'VolunteerAdminTasksVolunteerScreen.dart';
import 'VolunteerAdminViewAllVolunteerScreen.dart';
import 'VolunteerAdminAllJoiningRequestsScreen.dart';


class VolunteerAdminSidbarScreen extends StatefulWidget {
  @override
  _VolunteerAdminSidbarScreenState createState() => _VolunteerAdminSidbarScreenState();
}

class _VolunteerAdminSidbarScreenState extends State<VolunteerAdminSidbarScreen> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;
  bool showFamilySubmenu = false;
  bool showDistributionsSubmenu = false;


  final List<Widget> screens = [
    BlocProvider(
        create:(context) => GetAllVolunteersCubit(),

        child: VolunteerAdminViewAllVolunteerScreen()),
    BlocProvider(
      create:(context) => GetAllVolunteerRequestsCubit(),
      child: VolunteerAdminRequestsScreen(),
    ), // ✅ هذه هي شاشة طلبات التطوع

    BlocProvider(
      create:(context) => GetAllJoiningRequestsCubit(),
      child: VolunteerAdminAllJoiningRequestsScreen(),
    ),
<<<<<<< HEAD

    VolunteerAdminTasksVolunteerScreen(),

    SponsorshipAdminTasksVolunteerScreen(),
=======
>>>>>>> 64c70390a47dfa595922d84989e98bb3861740b9
    BlocProvider(
      create:(context) => GetMyCreatedTasksCubit(),
      child:     VolunteerAdminTasksVolunteerScreen(),

    ),

    // SponsorshipAdminTasksVolunteerScreen(),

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
                          title: "المتطوعين",
                          selectedIndex: selectedIndex,
                          index: 0,
                          icon: Icons.people_alt,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                        ),
                        buildMenuItem(
                          title: "طلبات التطوع",
                          selectedIndex: selectedIndex,
                          index: 1,
                          icon: Icons.list_alt,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 1;
                            });
                          },
                        ),
                        buildMenuItem(
                          title: "طلبات الانتساب",
                          selectedIndex: selectedIndex,
                          index: 2,
                          icon: Icons.list_alt,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 2;
                            });
                          },
                        ),
                        buildMenuItem(
                          title: ConstStrings.VolunteerTasks,
                          selectedIndex: selectedIndex,
                          index: 3,
                          icon:Icons.task_outlined ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 3;
                            });
                          },
                        ),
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

