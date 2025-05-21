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

                    layout: ResponsiveRowColumnType.COLUMN, // أو .ROW حسب العرض
                    rowSpacing: 16,
                    columnSpacing: 32, // مسافة بين العناصر إذا كانت على صف واحد (أفقي)

                    children: [
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.FamilyInformation, [
                          Row(
                            children: [
                              Flexible(
                                  fit: FlexFit.loose,
                                  child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(
                                  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),



                            ],
                          ),
                          SizedBox(height: 50,),
                          Row(
                            children: [
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),


                            ],
                          ),



                        ]),
                      ),

                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
                          Row(
                            children: [
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),



                            ],
                          ),
                          SizedBox(height: 50,),
                          Row(
                            children: [
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),
                              Flexible(  fit: FlexFit.loose,child: infoRow(Icons.person, ConstStrings.MotherName+" :", "نسرين محمد",context)),


                            ],
                          ),


                        ]),
                      ),
                    ],
                  ),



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

