import 'package:flutter/material.dart';
import 'package:kccd_web/component/button_component.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'SponsorshipAdminFamilyInformationForPrioritiesScreen.dart';
import 'SponsorshipAdminNominatedFamilyInformationScreen.dart';


class SponsorshipAdminPrioritiesScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminPrioritiesScreen> createState() => _SponsorshipAdminPrioritiesScreenState();
}

class _SponsorshipAdminPrioritiesScreenState extends State<SponsorshipAdminPrioritiesScreen>
    with SingleTickerProviderStateMixin{
  TabController? _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }
  final TextEditingController searchController = TextEditingController();

  final List<String> prioritieType = [ConstStrings.first,ConstStrings.second,ConstStrings.third,ConstStrings.fourth,ConstStrings.fifth];



  String? SelectPrioritieType;

  String? selectedFilter;


  bool isSelected(String filter) => selectedFilters.contains(filter);

  List<String> selectedFilters = [];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    int crossAxisCount = 2;

    if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 800) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          SizedBox(height: 10),

          SizedBox(
            width: screenWidth * 0.4,
            child: TabBar(

              controller: _tabController,
              tabs: [
                Tab(text: ConstStrings.Priorities),
                Tab(text: ConstStrings.nominatedFamilies),


              ],
              labelColor: Colors.black,
              indicatorColor: ConstColors.darkBlue,

            dividerColor: Colors.white,
            ),
          ),

          Expanded(
            child: TabBarView(

              controller: _tabController,
              children: [
                prioritie(),
                nominatedFamilies(screenHeight * 0.06,screenWidth * 0.06, screenWidth * 0.009,),
              ],
            ),
          ),



        ],
      ),
    );


  }

Widget prioritie(){
    return Column(
      children: [
        SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [




                      buildSelectableButton(
                        context: context,
                        label:ConstStrings.Everyone,
                        isSelected: selectedFilter == ConstStrings.Everyone,
                        onTap: () {
                          setState(() {
                            selectedFilter =ConstStrings.Everyone;
                          });
                        },
                      ),

                      SizedBox(width: 12),

                      buildCustomDropdown(
                        value: SelectPrioritieType,
                        items: prioritieType,
                        onChanged: (val) {
                          setState(() {
                            SelectPrioritieType = val;
                          });
                        },
                        hint: ConstStrings.Priority,
                      ),

                    ],
                  ),
                ),
              ),
            ),

            SizedBox(width: 10),

          ],
        ),


        SizedBox(height: 20),

        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
              mainAxisExtent: 200
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  buildCardWithOutIcon(

                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 40
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          labeledText(ConstStrings.NameOfProvider, "محمد أحمد"),
                          SizedBox(height: 10,),

                          labeledText(ConstStrings.NumberOfChildren, "3"),
                          SizedBox(height: 10,),

                          labeledText(ConstStrings.Classification, "أولوية"),
                          SizedBox(height: 10,),

                          // labeledText(ConstStrings.TotalBalance, "500 ل.س"),
                          // SizedBox(height: 10,),



                        ],
                      ),
                    ),

                  )

                      .animate()
                      .fade(delay: (100 * index).ms, duration: 300.ms)
                      .scale(begin: Offset(0.95, 0.95)),
                  Positioned(
                    bottom: 25,
                    left: 20,
                    child: TextButton(
                      onPressed: () {
                        Navigat_To(context, SponsorshipAdminFamilyInformationForPrioritiesScreen());

                      },
                      child: Text(ConstStrings.Details,
                        // style: TextStyle(color:ConstColors.orange),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        ),

      ],
    )
      ;
}
  Widget nominatedFamilies(buttonHeight,buttonWidth,fontSize){
    return Column(
      children: [


        SizedBox(height: 20),

        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            //   maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
            //   mainAxisSpacing: 16,
            //   crossAxisSpacing: 16,
            //   childAspectRatio: 1, // نسبة العرض إلى الارتفاع

                maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
                mainAxisExtent: 200
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  buildCardWithOutIcon(

                    child: Padding(
                      padding: const EdgeInsets.only(
                          top: 40
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          labeledText(ConstStrings.NameOfProvider, "محمد أحمد"),
                          SizedBox(height: 5,),

                          labeledText(ConstStrings.NumberOfChildren, "3"),
                          SizedBox(height: 5,),

                          labeledText(ConstStrings.Classification, "أولوية"),
                          // SizedBox(height: 5,),

                          // labeledText(ConstStrings.TotalBalance, "500 ل.س"),
                          SizedBox(height: 30,),

                         // Row(
                         //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         //
                         //
                         //    children: [
                         //      customButton(
                         //
                         //        // size:Size(buttonWidth, buttonHeight),
                         //        // fontsize: fontSize,
                         //        icon: null,
                         //
                         //        text: ConstStrings.Refusal,
                         //        color: Colors.red,
                         //        onPressed:(){},
                         //      ),
                         //      customButton(
                         //        // size:Size(buttonWidth, buttonHeight),
                         //        icon: null,
                         //
                         //        text: ConstStrings.Acceptance,
                         //        color: Colors.green,
                         //        onPressed:(){},
                         //        // fontsize: fontSize,
                         //      ),
                         //    ],
                         //  ),

                        ],
                      ),
                    ),

                  )

                      .animate()
                      .fade(delay: (100 * index).ms, duration: 300.ms)
                      .scale(begin: Offset(0.95, 0.95)),

                  // Positioned(
                  //   bottom: 60,
                  //   child: Padding(
                  //     padding: const EdgeInsets.symmetric(
                  //         horizontal: 20
                  //     ),                      child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //
                  //
                  //       children: [
                  //         customButton(
                  //           text: ConstStrings.Refusal,
                  //           color: Colors.red,
                  //           onPressed:(){},
                  //         ),
                  //         customButton(
                  //           text: ConstStrings.Acceptance,
                  //           color: Colors.green,
                  //           onPressed:(){},
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  Positioned(
                    bottom: 25,
                    left: 20,
                    child: TextButton(
                      onPressed: () {
                        Navigat_To(context, SponsorshipAdminNominatedFamilyInformationScreen());

                      },
                      child: Text(ConstStrings.Details,
                        // style: TextStyle(color:ConstColors.orange),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        ),

      ],
    )
    ;
  }




}
