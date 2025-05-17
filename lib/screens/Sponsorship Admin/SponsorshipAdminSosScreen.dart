import 'package:flutter/material.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';
import 'SponsorshipAdminFamilyInformationForSOS_Screen.dart';

class SponsorshipAdminSOS_Screen extends StatefulWidget {
  @override
  State<SponsorshipAdminSOS_Screen> createState() => _SponsorshipAdminSOS_ScreenState();
}

class _SponsorshipAdminSOS_ScreenState extends State<SponsorshipAdminSOS_Screen> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;

    if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 800) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          SizedBox(height: 20),


          ListOfFamilies(),
        ],
      ),
    );


  }

  Widget ListOfFamilies(){
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          // maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
          // mainAxisSpacing: 16,
          // crossAxisSpacing: 16,
          // childAspectRatio: 1, // نسبة العرض إلى الارتفاع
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
                      top: 30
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

                      labeledText(ConstStrings.TotalBalance, "500 ل.س"),
                      SizedBox(height: 10,),



                    ],
                  ),
                ),

              )

                  .animate()
                  .fade(delay: (100 * index).ms, duration: 300.ms)
                  .scale(begin: Offset(0.95, 0.95)),
              Positioned(
                bottom: 20,
                left: 20,
                child: TextButton(
                  onPressed: () {
                    Navigat_To(context, SponsorshipAdminFamilyInformationForSOS_Screen());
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
    );

  }



}
