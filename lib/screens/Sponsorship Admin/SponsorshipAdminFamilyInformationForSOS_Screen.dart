import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SponsorshipAdminFamilyInformationForSOS_Screen extends StatelessWidget {
  const SponsorshipAdminFamilyInformationForSOS_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(

          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  ConstStrings.TotalBalance+" :  100,000,000 ل.س ",
                  style: TextStyle(fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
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
                      // ResponsiveRowColumnItem(
                      //   rowFlex: 1,
                      //   child: buildCardInformation(ConstStrings.FamilyInformation, [
                      //     infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",
                      //         Icons.people_alt_outlined,ConstStrings.MaritalStatus+ " :", "مطلقة",context),
                      //     infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                      //         Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "مريض",context),
                      //     infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "ربيع",
                      //         Icons.people, ConstStrings.Kinship+" :", "عم",context),
                      //
                      //
                      //   ]),
                      // ),
                      // ResponsiveRowColumnItem(
                      //   rowFlex: 1,
                      //   child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                      //     infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "محمد",
                      //         Icons.call,ConstStrings.ContactNumber+ " :", "098898989",context),
                      //     infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                      //         Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "اجار",context),
                      //     infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                      //         null, "", "",context),
                      //
                      //
                      //   ]),
                      // ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.FamilyInformation, [
                          infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.MaritalStatus+ " :", "مطلقة",context),
                          infoRowDouble(Icons.person, ConstStrings.healthStatuOfMother+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.NationalIDforMother+ " :", "234567456789",context),
                          infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                              Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "مريض",context),
                          infoRowDouble(Icons.person, ConstStrings.NationalIDforFather+" :", "23456789",
                              null," ", " ",context),
                          infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "ربيع",
                              Icons.people, ConstStrings.Kinship+" :", "عم",context),
                          infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.Kinship+ " :", "مطلقة",context),


                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                          SizedBox(height: 20,),

                          infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "2345678",
                              Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "098898989",context),
                          SizedBox(height: 60,),
                          infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                              Icons.location_on,ConstStrings.sector+ " :", "1",context),
                          infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                              Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "اجار",context),
                          // infoRowDouble(Icons.location_on,ConstStrings.sector+ " :", "1",
                          //     null, "", "",context),
                          SizedBox(height: 100,),


                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(ConstStrings.children, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                        color: ConstColors.darkBlue)),
                  ),

                  const SizedBox(height: 12),
                  buildDynamicChildrenTable(
                    headers: [

                      headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                      headerCellForChildrenTable(ConstStrings.Gender, Icons.person),

                      headerCellForChildrenTable(ConstStrings.age, Icons.badge),
                      headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                      headerCellForChildrenTable(ConstStrings.Type_of_sponsorship, Icons.volunteer_activism_outlined),

                    ],
                    data: [

                      {
                        'name': 'احمد العبد الله',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'mony': '100.000 ل.س',

                      },
                      {
                        'name': 'احمد العبد الله',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'mony': '100.000 ل.س',

                      },
                      {
                        'name': 'احمد العبد الله',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'mony': '100.000 ل.س',

                      },

                    ],
                    rowBuilder: (child) => [
                      cellForChildrenTable(child['name']!),
                      cellForChildrenTable(child['Gender']!),

                      cellForChildrenTable(child['age']!),
                      cellForChildrenTable(child['grade']!),
                      cellForChildrenTable(child['mony']!),



                    ],
                  ),
                  const SizedBox(height: 30),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(ConstStrings.providedDistributions, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                        color: ConstColors.darkBlue)),
                  ),
                  buildDynamicChildrenTable(
                    headers: [

                      headerCellForChildrenTable(ConstStrings.DistributionName, Icons.volunteer_activism_sharp),
                      headerCellForChildrenTable(ConstStrings.amount, Icons.attach_money),
                      // headerCell(ConstStrings.Notes, Icons.note_alt_outlined),
                      Container(
                        width: 300,

                        child: Center(
                          child: Row(
                            children: [
                              Icon(Icons.note_alt_outlined, size: 16,
                                color: ConstColors.orange,),
                              SizedBox(width: 4),
                              Text(ConstStrings.Notes, style: TextStyle(fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue)),
                            ],
                          ),
                        ),
                      ),
                    ],
                    data: [
                      {
                        'DistributionName': 'احمد العبد الله',
                        'amount': '10',
                        'Notes': 'Icons.note_alt_outlinedIc_outlinedالخامس الاعدادي',

                      },
                      {
                        'DistributionName': 'احمد العبد الله',
                        'amount': '10',
                        'Notes': 'Icons.note_alt_os.note_alt_outlinedالخامس الاعدادي',

                      }, {
                        'DistributionName': 'احمد العبد الله',
                        'amount': '10',
                        'Notes': 'Icons.notedIcons.note_alt_outlinedالخامس الاعدادي',

                      },
                    ],
                    rowBuilder: (child) => [
                      cellForChildrenTable(child['DistributionName']!),
                      cellForChildrenTable(child['amount']!),
                      // cell(child['Notes']!),
                      Container(
                        width: 300,
                        child: Text(
                          child['Notes']!,
                          style: TextStyle(color: Colors.black),
                        ),
                      ),


                    ],
                  ),
                  // ResponsiveRowColumn(
                  //   layout: MediaQuery.of(context).size.width < 1000
                  //       ? ResponsiveRowColumnType.COLUMN
                  //       : ResponsiveRowColumnType.ROW,
                  //   rowSpacing: 16,
                  //   columnSpacing: 16,
                  //   children: [
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child:   Column(
                  //         children: [
                  //
                  //         ],
                  //       ),
                  //     ),
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child:       Column(
                  //         children: [
                  //
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // const Align(
                  //   alignment: Alignment.center,
                  //   child: Text(ConstStrings.children, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,
                  //       color: ConstColors.darkBlue)),
                  // ),
                  //
                  // const SizedBox(height: 12),
                  // buildDynamicChildrenTable(
                  //   headers: [
                  //
                  //     headerCell(ConstStrings.childName, Icons.person),
                  //     headerCell(ConstStrings.age, Icons.badge),
                  //     headerCell(ConstStrings.classroom, Icons.school),
                  //     headerCell(ConstStrings.Type_of_sponsorship, Icons.volunteer_activism_outlined),
                  //
                  //   ],
                  //   data: [
                  //
                  //     {
                  //       'name': 'احمد العبد الله',
                  //       'age': '10',
                  //       'grade': 'الخامس الاعدادي',
                  //       'mony': '100.000 ل.س',
                  //
                  //     },
                  //     {
                  //       'name': 'احمد العبد الله',
                  //       'age': '10',
                  //       'grade': 'الخامس الاعدادي',
                  //       'mony': '100.000 ل.س',
                  //
                  //     },
                  //     {
                  //       'name': 'احمد العبد الله',
                  //       'age': '10',
                  //       'grade': 'الخامس الاعدادي',
                  //       'mony': '100.000 ل.س',
                  //
                  //     },
                  //
                  //   ],
                  //   rowBuilder: (child) => [
                  //     cell(child['name']!),
                  //     cell(child['age']!),
                  //     cell(child['grade']!),
                  //     cell(child['mony']!),
                  //
                  //
                  //
                  //   ],
                  // ),
                  // const SizedBox(height: 30),
                  // const Align(
                  //   alignment: Alignment.center,
                  //   child: Text(ConstStrings.providedDistributions, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold,
                  //       color: ConstColors.darkBlue)),
                  // ),
                  // const SizedBox(height: 12),
                  // buildDynamicChildrenTable(
                  //   headers: [
                  //
                  //     headerCell(ConstStrings.DistributionName, Icons.volunteer_activism_sharp),
                  //     headerCell(ConstStrings.amount, Icons.attach_money),
                  //     // headerCell(ConstStrings.Notes, Icons.note_alt_outlined),
                  //     Container(
                  //       width: 250,
                  //
                  //       child: Center(
                  //         child: Row(
                  //           children: [
                  //             Icon(Icons.note_alt_outlined, size: 16,
                  //               color: ConstColors.orange,),
                  //             SizedBox(width: 4),
                  //             Text(ConstStrings.Notes, style: TextStyle(fontWeight: FontWeight.bold,
                  //                 color: ConstColors.darkBlue)),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  //   data: [
                  //     {
                  //       'DistributionName': 'احمد العبد الله',
                  //       'amount': '10',
                  //       'Notes': 'Icons.note_alt_outlinedIcons.note_alt_outlinedIcons.note_alt_outlinedIcons.note_alt_outlinedالخامس الاعدادي',
                  //
                  //     },
                  //   ],
                  //   rowBuilder: (child) => [
                  //     cell(child['DistributionName']!),
                  //     cell(child['amount']!),
                  //     // cell(child['Notes']!),
                  //     Container(
                  //       width: 250,
                  //       child: Text(
                  //         child['Notes']!,
                  //         style: TextStyle(color: Colors.black),
                  //       ),
                  //     ),
                  //
                  //
                  //   ],
                  // ),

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

            )
          ],
        ),
      ),
    );
  }


}
