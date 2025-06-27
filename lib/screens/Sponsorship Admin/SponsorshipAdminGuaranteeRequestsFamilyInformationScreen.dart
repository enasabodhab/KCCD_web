import 'package:flutter/material.dart';
import 'package:kccd_web/constant/strings.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/card_component.dart';
import '../../constant/colors.dart';


class SponsorshipAdminGuaranteeRequestsFamilyInformationScreen extends StatelessWidget {
  const SponsorshipAdminGuaranteeRequestsFamilyInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(),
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
                                  Icons.family_restroom,ConstStrings.NumberOfChildren+ " :", "5",context),
                              // infoRowDouble(Icons.family_restroom,ConstStrings.NumberOfChildren+ " :", "5",
                              //     null, "", "",context),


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
                  // ResponsiveRowColumn(
                  //
                  //   layout: ResponsiveRowColumnType.COLUMN, // أو .ROW حسب العرض
                  //   rowSpacing: 16,
                  //   columnSpacing: 32, // مسافة بين العناصر إذا كانت على صف واحد (أفقي)
                  //
                  //   children: [
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: buildCardInformation(ConstStrings.FamilyInformation, [
                  //         Row(
                  //           children: [
                  //             Flexible(
                  //                 fit: FlexFit.loose,
                  //                 child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(
                  //                 fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //
                  //
                  //
                  //           ],
                  //         ),
                  //         SizedBox(height: 50,),
                  //         Row(
                  //           children: [
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //
                  //
                  //           ],
                  //         ),
                  //
                  //
                  //
                  //       ]),
                  //     ),
                  //
                  //     ResponsiveRowColumnItem(
                  //       rowFlex: 1,
                  //       child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                  //         Row(
                  //           children: [
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //
                  //
                  //
                  //           ],
                  //         ),
                  //         SizedBox(height: 50,),
                  //         Row(
                  //           children: [
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //             Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                  //
                  //
                  //           ],
                  //         ),
                  //
                  //
                  //       ]),
                  //     ),
                  //   ],
                  // ),



                  const SizedBox(height: 80), // مسافة قبل زر التعديل
                ],
              ),
            ),
             ],
        ),
      ),
    );
  }



}

