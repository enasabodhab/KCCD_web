import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class ChildDetailsScreen extends StatelessWidget {
  const ChildDetailsScreen({super.key});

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
                          // SizedBox(height: 20,),

                          infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "2345678",
                              Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "098898989",context),
                          // SizedBox(height: 60,),
                          infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                              Icons.location_on,ConstStrings.sector+ " :", "1",context),
                          infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                              Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "اجار",context),
                          // infoRowDouble(Icons.location_on,ConstStrings.sector+ " :", "1",
                          //     null, "", "",context),
                          SizedBox(height: 180,),


                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ResponsiveRowColumn(
                    layout: MediaQuery.of(context).size.width < 1000
                        ? ResponsiveRowColumnType.COLUMN
                        : ResponsiveRowColumnType.ROW,
                    rowSpacing: 16,
                    columnSpacing: 16,
                    children: [
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.ChildInformation, [
                          infoRowDouble(Icons.person, ConstStrings.childName+" :", "فاطمةsdfjhgfdsdfghgfdxdfgghjkjhdfghjkjhghj",
                              Icons.badge,ConstStrings.age+ " :", "محمد",context),
                          infoRowDouble(Icons.school,ConstStrings.classroom+ " :" , "محمد",
                              Icons.volunteer_activism_outlined, ConstStrings.Type_of_sponsorship+" :", "عم",context),

                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.providedDistributions, [
                          infoRowDouble(Icons.checkroom, ConstStrings.ClothingAndShoes+" :", "الكسوة - الشارع العام",
                              Icons.menu_book,ConstStrings.Stationery+ " :", "098898989",context),
                          infoRowDouble(Icons.cast_for_education,ConstStrings.TrainingCourses+ " :", "جيدة",
                              Icons.volunteer_activism,ConstStrings.OtherDistributions+ " :", "جيدة",context),


                        ]),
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
              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                  backgroundColor: ConstColors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {},
                icon: const Icon(Icons.edit, color: Colors.white),
                label: const Text(ConstStrings.edit, style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }


}

