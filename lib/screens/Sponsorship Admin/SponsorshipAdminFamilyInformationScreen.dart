import 'package:flutter/material.dart';
import 'package:kccd_web/component/components.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditFamilyInformationScreen.dart';

class SponsorshipAdminFamilyInformationScreen extends StatelessWidget {
  const SponsorshipAdminFamilyInformationScreen({super.key});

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
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: Column(
                          children: [
                            buildCardInformation(ConstStrings.FamilyInformation, [
                              infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "رانيا الطير",
                                  Icons.family_restroom,ConstStrings.MaritalStatus+ " :", "أرملة",context),
                              infoRowDouble(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother+" :", "جيدة",
                                  Icons.numbers,ConstStrings.NationalIDforMother+ " :", "0987654321",context),
                              infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                                  Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "جيدة",context),
                              infoRowDouble(Icons.numbers, ConstStrings.NationalIDforFather+" :", "1234567890",
                                  null," ", " ",context),


                            ]),
                            buildCardInformation(ConstStrings.ProviderAndGuardianInformation, [

                              infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "أحمد العبد الله",
                                  Icons.people_alt_outlined, ConstStrings.ProviderKinship+" :", "عم",context),
                              infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "أحمد العبد الله",
                                  Icons.people_alt_outlined,ConstStrings.ProviderKinship+ " :", "عم",context),


                            ]),
                          ],
                        ),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: Column(
                          children: [
                            buildCardInformation(ConstStrings.HousingInformation, [
                              SizedBox(height: 20,),

                              // infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "2345678",
                              //     Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "098898989",context),
                              // SizedBox(height: 60,),
                              infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                                  Icons.location_on,ConstStrings.sector+ " :", "2",context),
                              infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                                  Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "إيجار",context),
                              // infoRowDouble(Icons.location_on,ConstStrings.sector+ " :", "1",
                              //     null, "", "",context),
                              SizedBox(height: 90,),


                            ]),
                            buildCardInformation(ConstStrings.ContactInformation, [
                              SizedBox(height: 20,),

                              infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "12345",
                                  Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "09876543",context),
                              SizedBox(height: 40,),

                            ]),
                          ],
                        ),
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
                      headerCellForChildrenTable(ConstStrings.ClothingAndShoes, Icons.checkroom),
                      headerCellForChildrenTable(ConstStrings.Stationery, Icons.menu_book),
                      headerCellForChildrenTable(ConstStrings.OtherDistributions, Icons.volunteer_activism),
                      headerCellForChildrenTable(ConstStrings.TrainingCourses, Icons.cast_for_education),
                    ],
                    data: [

                      {
                        'name': 'أحمد',
                        'Gender': 'ذكر',

                        'age': '10',
                        'grade': 'الصف الرابع',
                        'type': 'خارجية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },
                      {
                        'name': 'أحمد',
                        'Gender': 'ذكر',

                        'age': '10',
                        'grade': 'الصف الرابع',
                        'type': 'خارجية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },  {
                        'name': 'أحمد',
                        'Gender': 'ذكر',

                        'age': '10',
                        'grade': 'الصف الرابع',
                        'type': 'خارجية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },  {
                        'name': 'أحمد',
                        'Gender': 'ذكر',

                        'age': '10',
                        'grade': 'الصف الرابع',
                        'type': 'خارجية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },

                    ],
                    rowBuilder: (child) => [
                      cellForChildrenTable(child['name']!),
                      cellForChildrenTable(child['Gender']!),

                      cellForChildrenTable(child['age']!),
                      cellForChildrenTable(child['grade']!),
                      cellForChildrenTable(child['type']!),


                      cellForChildrenTable(child['clothes']!),
                      cellForChildrenTable(child['stationery']!),
                      cellForChildrenTable(child['training']!),
                      cellForChildrenTable(child['other']!,),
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
                onPressed: () {
                  // Navigat_To(context,
                  //     SponsorshipAdminEditFamilyInformationScreen()
                  // );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SponsorshipAdminEditFamilyInformationScreen(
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
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية", "100.000 ل.س", "100.000 ل.س", "100.000 ل.س", "دورة 100.000 ل.س"
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية", "100.000 ل.س", "100.000 ل.س", "100.000 ل.س", "دورة 100.000 ل.س"
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية", "100.000 ل.س", "100.000 ل.س", "100.000 ل.س", "دورة 100.000 ل.س"
                          ],
                          [
                            "أحمد", "ذكر", "10", "الصف الرابع", "خارجية", "100.000 ل.س", "100.000 ل.س", "100.000 ل.س", "دورة 100.000 ل.س"
                          ],
                        ],
                      ),
                    ),
                  );

                },
                text:ConstStrings.edit ,
                icon: Icons.edit,
              ),

            )          ],
        ),
      ),
    );
  }


}

