import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'SuperAdminViewAllprograms.dart';

class Superadminhomescreen extends StatefulWidget {
  const Superadminhomescreen({Key? key}) : super(key: key);

  @override
  State<Superadminhomescreen> createState() => _SuperadminhomescreenState();
}

class _SuperadminhomescreenState extends State<Superadminhomescreen> {
  @override
    bool isSidebarExpanded = true;
    int selectedIndex = 0;
    bool showFamilySubmenu = false;
    bool showDistributionsSubmenu = false;


    final List<Widget> screens = [
      SuperadminviewallProgram()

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
                          buildMenuItem(
                            title:  ConstStrings.AllPrograms,
                            selectedIndex: selectedIndex,
                            index: 1,
                            icon:Icons.filter_frames_outlined ,
                            onToggle: () {
                              setState(() {
                                selectedIndex = 1;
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
    }  }


