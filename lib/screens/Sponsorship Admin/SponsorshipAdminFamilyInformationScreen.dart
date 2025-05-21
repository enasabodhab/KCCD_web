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
                      headerCellForChildrenTable(ConstStrings.ClothingAndShoes, Icons.checkroom),
                      headerCellForChildrenTable(ConstStrings.Stationery, Icons.menu_book),
                      headerCellForChildrenTable(ConstStrings.OtherDistributions, Icons.volunteer_activism),
                      headerCellForChildrenTable(ConstStrings.TrainingCourses, Icons.cast_for_education),
                    ],
                    data: [

                      {
                        'name': 'احمد العبد الله',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'type': 'داخلية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },
                      {
                        'name': 'احمد احمد',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'type': 'داخلية',
                        'clothes': '100.000 ل.س',
                        'stationery': '100.000 ل.س',
                        'training': '100.000 ل.س',

                        'other': '100.000 ل.س',
                      },
                      {
                        'name': 'احمد احمد',
                        'Gender': 'احمد العبد الله',

                        'age': '10',
                        'grade': 'الخامس الاعدادي',
                        'type': 'داخلية',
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
                  Navigat_To(context, EditFamilyScreen());
                },
                text:ConstStrings.edit ,
                icon: Icons.edit,
              ),

            )          ],
        ),
      ),
    );
  }
  void showEditFamilyDialog(BuildContext context) {
    final motherController = TextEditingController(text: "نسرين محمد");
    final maritalStatusController = TextEditingController(text: "مطلقة");
    final fatherController = TextEditingController(text: "محمد العبد الله");
    final healthController = TextEditingController(text: "مريض");
    final providerController = TextEditingController(text: "ربيع");
    final kinshipController = TextEditingController(text: "عم");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("تعديل بيانات العائلة"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildEditableRow("اسم الأم", motherController),
                _buildEditableRow("الحالة الاجتماعية", maritalStatusController),
                _buildEditableRow("اسم الأب", fatherController),
                _buildEditableRow("الحالة الصحية", healthController),
                _buildEditableRow("المعيل", providerController),
                _buildEditableRow("صلة القرابة", kinshipController),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                // هون فيك تحفظ البيانات أو تطبعها مؤقتًا
                print(motherController.text);
                Navigator.pop(context);
              },
              child: Text("حفظ"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildEditableRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }


}

