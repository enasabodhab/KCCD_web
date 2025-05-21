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
                          SizedBox(height: 30,),

                          infoRowDouble(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.MaritalStatus+ " :", "مطلقة",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.person, ConstStrings.healthStatuOfMother+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.NationalIDforMother+ " :", "234567456789",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.person,ConstStrings.FatherName+ " :" , " محمد العبد الله",
                              Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather+" :", "مريض",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.person, ConstStrings.NationalIDforFather+" :", "23456789",
                              null," ", " ",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.family_restroom,ConstStrings.NumberOfChildren+ " :", "5",
                              null, "", "",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.person,ConstStrings.Provider+ " :", "ربيع",
                              Icons.people, ConstStrings.Kinship+" :", "عم",context),
                          SizedBox(height: 10,),

                          infoRowDouble(Icons.person, ConstStrings.Guardian+" :", "نسرين محمد",
                              Icons.people_alt_outlined,ConstStrings.Kinship+ " :", "عم",context),


                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                          SizedBox(height: 30,),

                          infoRowDouble(Icons.phone, ConstStrings.landlinePhoneNumber+" :", "2345678",
                              Icons.call,ConstStrings.mobileNumberOfGuardian+ " :", "098898989",context),
                          SizedBox(height: 60,),
                          infoRowDouble(Icons.location_on,ConstStrings.PlaceOfResidence+ " :", "الكسوة - الشارع العام",
                              Icons.location_on,ConstStrings.sector+ " :", "1",context),
                          infoRowDouble(Icons.house_outlined,ConstStrings.HousingStatus+ " :", "جيدة",
                              Icons.house_outlined,ConstStrings.NatureHfHousing+ " :", "اجار",context),
                          // infoRowDouble(Icons.location_on,ConstStrings.sector+ " :", "1",
                          //     null, "", "",context),
                          SizedBox(height: 230,),


                        ]),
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

