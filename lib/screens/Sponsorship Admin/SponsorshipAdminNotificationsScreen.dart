
import 'package:flutter/material.dart';

import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'CompareFamilyInfoScreen.dart';
import 'SponsorshipAdminTaskDetailsScreen.dart';

class SponsorshipAdminNotificationsScreen extends StatelessWidget {

  final List<Map<String, String>> stores=[
    {
      "name": "10/10/2025",
      "type": "رامي",
      "gender": "انهاء مهمة كشف",

    },{
      "name": "10/10/2025",
      "type": "ادمن الكفالة",
      "gender": "تعديل معلومات عائلة",

    },{
      "name": "10/10/2025",
      "type": "لينا",
      "gender": "اخذ حضور طلاب",

    },{
      "name": "10/10/2025",
      "type": "رامي",
      "gender": "انهاء مهمة كشف",

    },{
      "name": "10/10/2025",
      "type": "ادمن الكفالة",
      "gender": "تعديل معلومات عائلة",

    },{
      "name": "10/10/2025",
      "type": "لينا",
      "gender": "اخذ حضور طلاب",

    }
  ];

  SponsorshipAdminNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('عرض التنبيهات'),
            automaticallyImplyLeading: false,
          ),
          body: Padding(padding: EdgeInsets.all(8),
          child: Stack(
            children: [

              Positioned(
                right: 16,
                top: 10,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(

                    children: [
                      SizedBox(
                        width: 1010,
                        child: buildCustomTableHeader(
                          [

                            Container(
                              width: 300,
                              padding: const EdgeInsets.all(12),
                              alignment: Alignment.centerRight,
                              child:
                              Text(
                                'وصف التنبيه',
                                style:  TextStyle(fontSize: 14,
                                  color: ConstColors.darkBlue  ,

                                ),
                              ),
                            ),
                            CustomTableCell(text: 'التاريخ' ,
                              textColor: ConstColors.darkBlue,),
                            CustomTableCell(text:'المسؤول',
                              textColor: ConstColors.darkBlue,),

                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 1010,
                        height: screenHeight *0.76,
                        child: ListView.builder(
                          itemCount: stores.length,
                          itemBuilder: (context, index) {
                            final store = stores[index];

                            return buildCustomTableRow(
                              cells: [

                                Container(
                                  width: 300,
                                  padding: const EdgeInsets.all(12),
                                  alignment: Alignment.centerRight,
                                  child:
                                  Text(
                                    store['gender'] ?? "",
                                    style:  TextStyle(fontSize: 14,
                                      color: Colors.black  ,

                                    ),
                                  ),
                                ),
                                CustomTableCell(text: store['name'] ?? ""),
                                CustomTableCell(text: store['type'] ?? ""),
                                store['gender'] == "تعديل معلومات عائلة"?
                                Container(
                                    width: 200,
                                    padding: const EdgeInsets.all(12),
                                    alignment: Alignment.center,
                                    child:TextButton(
                                      onPressed:() {
                                        Navigat_To(context, FamilyComparisonScreen(
                                          newFamily: FamilyData(
                                            fff: 'أبناء أيتام',
                                            motherName: 'لينا',
                                            motherID: '123456',
                                            motherHealth: 'جيدة',
                                            fatherName: 'محمد',
                                            fatherID: '654321',
                                            fatherHealth: 'متوفى',
                                            maritalStatus: 'أرملة',
                                            address: 'دمشق - برزة',
                                            sector: '1',
                                            housingStatus: 'مقبول',
                                            housingType: 'ملك',
                                            childrenData: [
                                              {
                                                "اسم الطفل": "أحمد",
                                                "الجنس": "ذكر",
                                                "العمر": "10",
                                                "الصف": "الصف الرابع",
                                                "نوع الكفالة": "خارجية",
                                                "الملابس": "100,000 ل.س",
                                                "القرطاسية": "50,000 ل.س",
                                                "توزيعات أخرى": "0",
                                                "الدورات": "نعم",
                                              }
                                            ],
                                          ),
                                          oldFamily: FamilyData(
                                            fff: "أبناء لام مطلقة",
                                            motherName: 'رانيا',
                                            motherID: '123456',
                                            motherHealth: 'جيدة',
                                            fatherName: 'محمد',
                                            fatherID: '654321',
                                            fatherHealth: 'جيدة',
                                            maritalStatus: 'مطلقة',
                                            address: 'دمشق - برزة',
                                            sector: '1',
                                            housingStatus: 'مقبول',
                                            housingType: 'ملك',
                                            childrenData: [
                                              {
                                                "اسم الطفل": "أحمد",
                                                "الجنس": "ذكر",
                                                "العمر": "10",
                                                "الصف": "الصف الرابع",
                                                "نوع الكفالة": "خارجية",
                                                "الملابس": "80,000 ل.س", // فرق
                                                "القرطاسية": "50,000 ل.س",
                                                "توزيعات أخرى": "0",
                                                "الدورات": "نعم",
                                              }
                                            ],
                                          ),
                                        ));
                                      } ,
                                      child:   Text(
                                        ConstStrings.ViewDetails,
                                        style:  TextStyle(fontSize: 14,
                                          color: ConstColors.orange  ,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),)

                                ): const SizedBox(),
                              ],
                            )
                            ;

                          },
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ],
          ),),
        ),
      ),
    );
  }




}
