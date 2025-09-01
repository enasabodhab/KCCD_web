import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/GetAllFamilies cubit/GetAllFamilies_cubit.dart';
import '../../bloc/GetAllVolunteers cubit/GetAllVolunteers_cubit.dart';
import '../../bloc/getAllTasks cubit/getAllTasks_cubit.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../Sponsorship Admin/SponsorshipAdminFamiliesScreen.dart';
import '../Volunteer Admin/VolunteerAdminViewAllVolunteerScreen.dart';
import 'AdultsCoursesTabAdmin.dart';
import 'AlertViewScreenSuperAdmin.dart';
import 'CoursesSidebarScreenAdmin.dart';
import 'KafalaCoursesTabAdmin.dart';
import 'KidsCoursesTabAdmin.dart';
import 'SuperAdminAddAdmin1.dart';
import 'SuperAdminAddAdmin2.dart';
import 'SuperAdminAddAdmin3.dart';
import 'SuperAdminAddAdmin4.dart';
import 'SuperAdminAddAdmin5.dart';
import 'SuperAdminGetAllAdmin.dart';
import 'SuperAdminTasksViewScreen.dart';
import 'SuperAdminViewAllprograms.dart';
import 'SuperAdminVolunteersManagementScreen.dart';
import 'TasksVolunteerScreen.dart';

class Superadminhomescreen extends StatefulWidget {
  const Superadminhomescreen({Key? key}) : super(key: key);

  @override
  State<Superadminhomescreen> createState() => _SuperadminhomescreenState();
}

class _SuperadminhomescreenState extends State<Superadminhomescreen> {
  bool isSidebarExpanded = true;
  int selectedIndex = 0;
  bool _showDialogOnce = false;
  bool showCourseSubmenu = true;

  final List<Widget> screens = [
    SuperadminviewallProgram(),
    AdminManagementScreen(),
    KafalaCoursesTab(),                 // 3
    AdultsCoursesTab(),                 // 4
    KidsCoursesTab(),
    // SuperAdminVolunteersManagementScreen(),
    BlocProvider(
        create:(context) => GetAllVolunteersCubit(),

        child: VolunteerAdminViewAllVolunteerScreen()),
    TasksManagementScreen(),
    AlertViewScreen(),
    BlocProvider(
      create:(context) => getAllTasksCubit(),
      child:     AdminTasksVolunteerScreen(),

    ),
    BlocProvider(
        create: (context) => GetAllFamiliesCubit(),
        child: SponsorshipAdminFamiliesScreen()),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_showDialogOnce) {
        _showDialogOnce = true;
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            _showInitialDialog(context);
          }
        });
      }
    });
  }

  void _showInitialDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 8,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8,
          constraints: BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.supervised_user_circle,
                  size: 50,
                  color: ConstColors.darkBlue,
                ),
                const SizedBox(height: 16),
                Text(
                  "تعيين المدراء للبرامج",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ConstColors.darkBlue,
                  ),
                ),
                Divider(thickness: 2, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                const Text(
                  "عزيزي كما نعلم أن الجمعية لها خمسة برامج وكل برنامج له مدير حيث يمكنك تعيين المدراء الآن أو لاحقاً",
                  style: TextStyle(fontSize: 15, height: 1.5),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _showAddAdminDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ConstColors.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: Size(120, 45),
                      ),
                      child: const Text("تعيين الآن"),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        minimumSize: Size(120, 45),
                      ),
                      child: const Text("تعيين لاحقاً"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAddAdminDialog(BuildContext context) {
    int currentStep = 0;
    final PageController pageController = PageController();

    final List<Widget> steps = [
      AddAdmin1(
        onNext: () => pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onCancel: () => Navigator.pop(context),
      ),
      AddAdmin2(
        onNext: () => pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onBack: () => pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onCancel: () => Navigator.pop(context),
      ),
      AddAdmin3(
        onNext: () => pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onBack: () => pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onCancel: () => Navigator.pop(context),
      ),
      AddAdmin4(
        onNext: () => pageController.nextPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onBack: () => pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onCancel: () => Navigator.pop(context),
      ),
      AddAdmin5(
        onFinish: () {
          // showTopLeftSnackbar(context, "تم تعيين الذين قمت باختيارهم بنجاح");
          Navigator.pop(context);
        },
        onBack: () => pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut
        ),
        onCancel: () => Navigator.pop(context),
      ),
    ];

    showDialog(

      context: context,
      barrierDismissible: false,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            backgroundColor: ConstColors.white,
            insetPadding: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 8,
            child: Container(
              width: MediaQuery.of(context).size.width * 12.5,
              height: MediaQuery.of(context).size.height * 12.5,
              constraints: const BoxConstraints(
                maxWidth: 1200,
                maxHeight: 800,
              ),
              padding: const EdgeInsets.all(12),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "تعيين مدير برنامج",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ConstColors.darkBlue,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.grey),
                    const SizedBox(height: 8),
                    Expanded(
                      child: PageView(
                        controller: pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        children: steps,
                        onPageChanged: (index) {
                          setState(() {
                            currentStep = index;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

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
                          title: ConstStrings.AllPrograms,
                          selectedIndex: selectedIndex,
                          index: 0,
                          icon: Icons.filter_frames_outlined,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 0;
                            });
                          },
                        ),

                        buildMenuItem(
                          title: ConstStrings.AllAdmins,
                          selectedIndex: selectedIndex,
                          index: 1,
                          icon: Icons.people_sharp,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 1;
                            });
                          },
                        ),

                        // buildSidebarExpandableMenu(
                        //   title: "الدورات",
                        //   icon: Icons.menu_book,
                        //   isExpanded: showCourseSubmenu,
                        //   isSidebarExpanded: isSidebarExpanded,
                        //   selectedIndex: selectedIndex,
                        //   onToggle: () {
                        //     setState(() {
                        //       showCourseSubmenu = !showCourseSubmenu;
                        //     });
                        //   },
                        //   subItems: [
                        //     {
                        //       'label': "دورات الكفالة",
                        //       'icon': Icons.bookmark,
                        //       'index': 2, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         setState(() {
                        //           selectedIndex = 2;
                        //         });
                        //       },
                        //     },
                        //     {
                        //       'label': "دورات الكبار",
                        //       'icon': Icons.group,
                        //       'index': 3, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         setState(() {
                        //           selectedIndex =3;
                        //         });
                        //       },
                        //     },
                        //     {
                        //       'label': "دورات الصغار",
                        //       'icon': Icons.child_care,
                        //       'index': 4, // أضيفي هذا
                        //
                        //       'onTap': () {
                        //         setState(() {
                        //           selectedIndex =4;
                        //         });
                        //       },
                        //     },
                        //   ],
                        // ),
                        buildMenuItem(
                          title:" المتطوعين ",
                          selectedIndex: selectedIndex,
                          index: 5,
                          icon: Icons.people_outline_outlined,
                          onToggle: () {
                            setState(() {
                              selectedIndex =5;
                            });
                          },
                        ),
                        // buildMenuItem(
                        //   title:"  المهام ",
                        //   selectedIndex: selectedIndex,
                        //   index: 6,
                        //   icon: Icons.task,
                        //   onToggle: () {
                        //     setState(() {
                        //       selectedIndex =6;
                        //     });
                        //   },
                        // ),
                        // buildMenuItem(
                        //   title:" التنبيهات ",
                        //   selectedIndex: selectedIndex,
                        //   index: 7,
                        //   icon: Icons.alarm,
                        //   onToggle: () {
                        //     setState(() {
                        //       selectedIndex =7;
                        //     });
                        //   },
                        // ),
                        buildMenuItem(
                          title: ConstStrings.VolunteerTasks,
                          selectedIndex: selectedIndex,
                          index: 8,
                          icon:Icons.task_outlined ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 8;
                            });
                          },
                        ),
                        buildMenuItem(
                          title:  ConstStrings.theFamilies,
                          selectedIndex: selectedIndex,
                          index: 9,
                          icon:Icons.people ,
                          onToggle: () {
                            setState(() {
                              selectedIndex = 9;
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