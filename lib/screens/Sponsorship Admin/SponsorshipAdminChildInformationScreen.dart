import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SponsorshipAdminEditChildInformationScreen.dart';

class SponsorshipAdminChildInformationScreen extends StatelessWidget {
  const SponsorshipAdminChildInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(
          title: const Text("ملف الطفل", style: TextStyle(fontSize: 20)),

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
                  //           buildCardInformation(ConstStrings.ChildInformation, [
                  //             infoRowDouble(Icons.person, ConstStrings.childName+" :", "رامي",
                  //                 Icons.badge,ConstStrings.age+ " :", "10",context),
                  //             infoRowDouble(Icons.person, ConstStrings.Gender+" :", "ذكر",
                  //                 Icons.school,ConstStrings.classroom+ " :" , "الصف الرابع", context),
                  //             infoRowDouble(Icons.volunteer_activism_outlined, ConstStrings.Type_of_sponsorship+" :", "خارجية",
                  //                 null," ", " " ,context),
                  //
                  //           ]),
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
                  //
                  //           buildCardInformation(ConstStrings.ContactInformation, [
                  //             SizedBox(height: 20,),
                  //
                  //             infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "12345",
                  //                 Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "09876543",context),
                  //             // SizedBox(height: 40,),
                  //
                  //           ]),
                  //         ],
                  //       ),
                  //     ),
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: Column(
                  //         children: [
                  //           buildCardInformation(ConstStrings.ProviderAndGuardianInformation, [
                  //
                  //             infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "أحمد العبد الله",
                  //                 Icons.people_alt_outlined, ConstStrings.ProviderKinship+" :", "عم",context),
                  //             infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "أحمد العبد الله",
                  //                 Icons.people_alt_outlined,ConstStrings.ProviderKinship+ " :", "عم",context),
                  //             SizedBox(height: 20,),
                  //
                  //
                  //           ]),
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
                  //             // SizedBox(height: 90,),
                  //
                  //
                  //             SizedBox(height: 20,),
                  //
                  //           ]),
                  //           // buildCardInformation(ConstStrings.ContactInformation, [
                  //           //   SizedBox(height: 20,),
                  //           //
                  //           //   infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "12345",
                  //           //       Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "09876543",context),
                  //           //   // SizedBox(height: 40,),
                  //           //
                  //           // ]),
                  //           buildCardInformation(ConstStrings.providedDistributions, [
                  //             infoRowDouble(Icons.checkroom, ConstStrings.ClothingAndShoes+" :",  "500 ل.س",
                  //                 Icons.menu_book,ConstStrings.Stationery+ " :",  "500 ل.س",context),
                  //             infoRowDouble(Icons.cast_for_education,ConstStrings.TrainingCourses+ " :",  "500 ل.س",
                  //                 Icons.volunteer_activism,ConstStrings.OtherDistributions+ " :",  "500 ل.س",context),
                  //             SizedBox(height: 20,),
                  //
                  //
                  //           ]),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            buildInfoCard(
                              title: ConstStrings.ChildInformation,
                              icon: Icons.perm_identity,
                              children: [

                                buildInfoRow(Icons.person, ConstStrings.childName, "رامي"),
                                buildInfoRow( Icons.badge,ConstStrings.age, "10"),
                                buildInfoRow(Icons.person, ConstStrings.Gender, "ذكر"),
                                buildInfoRow(  Icons.school,ConstStrings.classroom , "الصف الرابع"),
                                buildInfoRow(Icons.volunteer_activism_outlined, ConstStrings.Type_of_sponsorship, "خارجية"),


                              ],
                            ),
                            const SizedBox(height: 20),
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
                                SizedBox(height: 25),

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
                                SizedBox(height: 25),



                              ],
                            ),
                            const SizedBox(height: 20),

                            buildInfoCard(
                              title: ConstStrings.providedDistributions,
                              icon: Icons.volunteer_activism_outlined,
                              children: [
                                buildInfoRow(Icons.checkroom, ConstStrings.ClothingAndShoes,  "500 ل.س"),
                                buildInfoRow( Icons.menu_book,ConstStrings.Stationery,  "500 ل.س"),
                                buildInfoRow(Icons.cast_for_education,ConstStrings.TrainingCourses,  "500 ل.س"),
                                buildInfoRow( Icons.volunteer_activism,ConstStrings.OtherDistributions,  "500 ل.س"),
                                SizedBox(height: 25),



                              ],
                            ),


                          ],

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
              child: ElevatedButton.icon(

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                  backgroundColor: ConstColors.orange,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SponsorshipAdminEditChildInformationScreen(
                        familyData: {
                          ConstStrings.childName: "رامي",
                          ConstStrings.age: "10",
                          ConstStrings.Gender: "ذكر",
                          ConstStrings.classroom: "الصف الرابع",
                          ConstStrings.Type_of_sponsorship: "خارجية",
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
                          ConstStrings.ClothingAndShoes:  "500 ل.س",
                          ConstStrings.Stationery:  "500 ل.س",
                          ConstStrings.TrainingCourses: "500 ل.س",
                          ConstStrings.OtherDistributions:  "500 ل.س",
                        },
                      ),
                    ),
                  );


                },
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

