import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SponsorshipAdminNominatedFamilyInformationScreen extends StatelessWidget {
  const SponsorshipAdminNominatedFamilyInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(

          actions: [
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: Center(
            //     child: Text(
            //       ConstStrings.TotalBalance+" :  100,000,000 ل.س ",
            //       style: TextStyle(fontSize: 20,
            //           fontWeight: FontWeight.bold,
            //           color: Colors.white),
            //     ),
            //   ),
            // ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: customButton(


                        icon: Icons.close,

                        text: ConstStrings.Refusal,
                        color: Colors.white,
                        onPressed:(){},
                        textColor:Colors.red ,
                        iconColor:Colors.red ,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: customButton(
                        icon: Icons.check,

                        text: ConstStrings.Acceptance,
                        color: Colors.white,
                        onPressed:(){},
                        iconColor: Colors.green,
                        textColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],

        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ListView(
                children: [
                  ResponsiveRowColumn(
                    layout: MediaQuery.of(context).size.width < 1000
                        ? ResponsiveRowColumnType.COLUMN
                        : ResponsiveRowColumnType.ROW,
                    rowSpacing: 16,
                    columnSpacing: 16,
                    children: [
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.FamilyInformation, [
                          infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.MaritalStatus+ " :", "مطلقة",context),
                          infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                              Icons.heart_broken_outlined, ConstStrings.HealthCondition+" :", "مريض",context),
                          infoRowDouble(Icons.person,ConstStrings.NameOfProvider+ " :", "ربيع",
                              Icons.people, ConstStrings.Kinship+" :", "عم",context),


                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                          infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "محمد",
                              Icons.call,ConstStrings.ContactNumber+ " :", "098898989",context),
                          infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                              Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "اجار",context),
                          infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                              null, "", "",context),


                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Align(
                    alignment: Alignment.center,
                    child: Text(ConstStrings.children, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,
                        color: ConstColors.darkBlue)),
                  ),
                  const SizedBox(height: 12),
                  buildDynamicChildrenTable(
                    headers: [

                      headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                      headerCellForChildrenTable(ConstStrings.age, Icons.badge),
                      headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                      headerCellForChildrenTable(ConstStrings.AdmissionStatus, Icons.help_outline),
                      // headerCell(ConstStrings.ClothingAndShoes, Icons.checkroom),
                      // headerCell(ConstStrings.Stationery, Icons.menu_book),
                      // headerCell(ConstStrings.OtherDistributions, Icons.volunteer_activism),
                      // headerCell(ConstStrings.TrainingCourses, Icons.cast_for_education),
                    ],
                    data: [

                      {
                        'name': 'احمد العبد الله',
                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'status': 'مقبول',

                      },
                      {
                        'name': 'احمد العبد الله',
                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'status': 'مقبول',

                      }, {
                        'name': 'احمد العبد الله',
                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'status': 'مقبول',

                      }, {
                        'name': 'احمد العبد الله',
                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'status': 'مرفوض',

                      },

                    ],
                    rowBuilder: (child) => [
                      cellForChildrenTable(child['name']!),
                      cellForChildrenTable(child['age']!),
                      cellForChildrenTable(child['grade']!),
                      cellForChildrenTable(child['status']!,color: child['status']=='مقبول' ?Colors.green :Colors.red),


                    ],
                  ),

                  const SizedBox(height: 80), // مسافة قبل زر التعديل
                ],
              ),
            ),
            // ✅ زر تعديل ثابت بأسفل اليسار
            Positioned(
              bottom: 16,
              left: 16,
              child: customButton(
                textColor:  Colors.white,
                iconColor:  Colors.white,
                color: ConstColors.orange,
                onPressed: (){},
                text:ConstStrings.edit ,
                icon: Icons.edit,
              ),

            ),
          ],
        ),
      ),
    );
  }


}
