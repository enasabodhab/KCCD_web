import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditFamilyInformationForSOS_Screen.dart';

class SponsorshipAdminFamilyInformationForSOS_Screen extends StatelessWidget {
  const SponsorshipAdminFamilyInformationForSOS_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(
          title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),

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
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            buildInfoCard(
                              title: ConstStrings.FamilyInformation,
                              icon: Icons.family_restroom,
                              children: [
                                buildInfoRow(Icons.person, ConstStrings.MotherName, "رانيا الطير"),
                                buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, "ارملة"),
                                buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother, "جيدة"),
                                buildInfoRow(Icons.numbers,ConstStrings.NationalIDforMother, "0987654321"),
                                buildInfoRow(Icons.person,ConstStrings.FatherName , " محمد العبد الله"),
                                buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, "جيدة"),
                                buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather+" :", "1234567890"),


                              ],
                            ),
                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: ConstStrings.ContactInformation,
                              icon: Icons.phone,
                              children: [
                                buildInfoRow(Icons.phone, ConstStrings.landlinePhoneNumber, "12345"),
                                buildInfoRow(
                                    Icons.call,ConstStrings.mobileNumberOfGuardian, "09876543"),

                              ],
                            ),

                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          children: [
                            buildInfoCard(
                              title: ConstStrings.ProviderAndGuardianInformation,
                              icon: Icons.people_outline,
                              children: [
                                buildInfoRow(Icons.person,ConstStrings.Provider, "أحمد العبد الله"),
                                buildInfoRow(
                                    Icons.people_alt_outlined, ConstStrings.ProviderKinship, "عم"),
                                buildInfoRow(Icons.person,ConstStrings.Guardian, "أحمد العبد الله"),
                                buildInfoRow(
                                    Icons.people_alt_outlined, ConstStrings.GuardianKinship, "عم"),
                                SizedBox(height: 20),

                              ],
                            ),
                            const SizedBox(height: 20),

                            buildInfoCard(
                              title: ConstStrings.HousingInformation,
                              icon: Icons.house,
                              children: [
                                buildInfoRow(Icons.location_on,ConstStrings.PlaceOfResidence, "الكسوة - الشارع العام"),
                                buildInfoRow(Icons.location_on,ConstStrings.sector, "2"),
                                buildInfoRow(Icons.house_outlined,ConstStrings.HousingStatus, "جيدة"),
                                buildInfoRow(Icons.house_outlined,ConstStrings.NatureHfHousing, "إيجار"),
                                SizedBox(height: 20),



                              ],
                            ),


                          ],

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
                  //       child: Column(
                  //         children: [
                  //           buildCardInformation(ConstStrings.FamilyInformation, [
                  //             infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "رانيا الطير",
                  //                 Icons.family_restroom,ConstStrings.MaritalStatus+ " :", "أرملة",context),
                  //             infoRowDouble(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother+" :", "جيدة",
                  //                 Icons.numbers,ConstStrings.NationalIDforMother+ " :", "0987654321",context),
                  //             infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                  //                 Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "جيدة",context),
                  //             infoRowDouble(Icons.numbers, ConstStrings.NationalIDforFather+" :", "1234567890",
                  //                 null," ", " ",context),
                  //
                  //
                  //           ]),
                  //           buildCardInformation(ConstStrings.ProviderAndGuardianInformation, [
                  //
                  //             infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "أحمد العبد الله",
                  //                 Icons.people_alt_outlined, ConstStrings.ProviderKinship+" :", "عم",context),
                  //             infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "أحمد العبد الله",
                  //                 Icons.people_alt_outlined,ConstStrings.ProviderKinship+ " :", "عم",context),
                  //
                  //
                  //           ]),
                  //         ],
                  //       ),
                  //     ),
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: Column(
                  //         children: [
                  //           buildCardInformation(ConstStrings.HousingInformation, [
                  //             SizedBox(height: 20,),
                  //
                  //             // infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "2345678",
                  //             //     Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "098898989",context),
                  //             // SizedBox(height: 60,),
                  //             infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                  //                 Icons.location_on,ConstStrings.sector+ " :", "2",context),
                  //             infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                  //                 Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "إيجار",context),
                  //             // infoRowDouble(Icons.location_on,ConstStrings.sector+ " :", "1",
                  //             //     null, "", "",context),
                  //             SizedBox(height: 90,),
                  //
                  //
                  //           ]),
                  //           buildCardInformation(ConstStrings.ContactInformation, [
                  //             SizedBox(height: 20,),
                  //
                  //             infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "12345",
                  //                 Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "09876543",context),
                  //             SizedBox(height: 40,),
                  //
                  //           ]),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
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
                  const SizedBox(height: 12),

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
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SponsorshipAdminEditFamilyInformationForSOS_Screen(
                        familyData: {

                          ConstStrings.MotherName: "رانيا الطير",
                          ConstStrings.MaritalStatus: "أرملة",
                          ConstStrings.healthStatuOfMother: "جيدة",
                          ConstStrings.NationalIDforMother: "0987654321",
                          ConstStrings.FatherName: "محمد العبد الله",
                          ConstStrings.healthStatuOfFather: "جيدة",
                          ConstStrings.NationalIDforFather: "1234567890",
                          ConstStrings.Provider: "أحمد العبد الله",
                          ConstStrings.ProviderKinship: "عم",
                          ConstStrings.Guardian: "أحمد العبد الله",

                          ConstStrings.GuardianKinship: "عم",

                          ConstStrings.landlinePhoneNumber: "12345",
                          ConstStrings.mobileNumberOfGuardian: "09876543",
                          ConstStrings.PlaceOfResidence: "الكسوة - الشارع العام",
                          ConstStrings.sector: "2",
                          ConstStrings.HousingStatus:"جيدة",
                          ConstStrings.NatureHfHousing: "إيجار" ,
                        },
                        childrenData: [
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية",
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية",
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية",
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية",
                          ],
                        ],
                        DistributionData: [
                          [
                            "سلة غذائية", "50 ل.س", "تم التوزيع بنصف الشهر سلة غذائية حجم كبير ",
                          ],
                          [
                            "سلة غذائية", "50 ل.س", "تم التوزيع بنصف الشهر سلة غذائية حجم كبير ",
                          ], [
                            "سلة غذائية", "50 ل.س", "تم التوزيع بنصف الشهر سلة غذائية حجم كبير ",
                          ],
                        ],
                      ),
                    ),
                  );


                },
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
