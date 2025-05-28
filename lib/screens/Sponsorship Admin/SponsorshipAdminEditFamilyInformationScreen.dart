// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:kccd_web/component/components.dart';
// // // // // import 'package:kccd_web/constant/strings.dart';
// // // // // import 'package:responsive_framework/responsive_framework.dart';
// // // // //
// // // // // import '../../component/button_component.dart';
// // // // // import '../../component/card_component.dart';
// // // // // import '../../component/dialog_component.dart';
// // // // // import '../../constant/colors.dart';
// // // // //
// // // // // class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
// // // // //   @override
// // // // //   State<SponsorshipAdminEditFamilyInformationScreen> createState() =>
// // // // //       _SponsorshipAdminEditFamilyInformationScreenState();
// // // // // }
// // // // //
// // // // // class _SponsorshipAdminEditFamilyInformationScreenState extends State<SponsorshipAdminEditFamilyInformationScreen> {
// // // // //   final nameController = TextEditingController(text: "نسرين محمد");
// // // // //   final maritalController = TextEditingController(text: "مطلقة");
// // // // //   final healthMotherController = TextEditingController(text: "نسرين محمد");
// // // // //   final nationalIdMotherController = TextEditingController(text: "234567456789");
// // // // //
// // // // //   final fatherNameController = TextEditingController(text: "محمد العبد الله");
// // // // //   final healthFatherController = TextEditingController(text: "مريض");
// // // // //   final nationalIdFatherController = TextEditingController(text: "23456789");
// // // // //
// // // // //   final providerNameController = TextEditingController(text: "ربيع");
// // // // //   final providerRelationController = TextEditingController(text: "عم");
// // // // //
// // // // //   final guardianNameController = TextEditingController(text: "نسرين محمد");
// // // // //   final guardianRelationController = TextEditingController(text: "مطلقة");
// // // // //
// // // // //   final landlineController = TextEditingController(text: "2345678");
// // // // //   final mobileController = TextEditingController(text: "098898989");
// // // // //   final locationController = TextEditingController(text: "الكسوة - الشارع العام");
// // // // //   final sectorController = TextEditingController(text: "1");
// // // // //   final housingStatusController = TextEditingController(text: "جيدة");
// // // // //   final housingTypeController = TextEditingController(text: "اجار");
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Directionality(
// // // // //       textDirection: TextDirection.rtl,
// // // // //       child: Scaffold(
// // // // //         appBar: AppBar(
// // // // //           actions: [
// // // // //             Padding(
// // // // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // //               child: Center(
// // // // //                 child: Text(
// // // // //                   "${ConstStrings.TotalBalance} :  100,000,000 ل.س ",
// // // // //                   style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //         body: Stack(
// // // // //           children: [
// // // // //             Padding(
// // // // //               padding: const EdgeInsets.all(16.0),
// // // // //               child: ListView(
// // // // //                 children: [
// // // // //                   ResponsiveRowColumn(
// // // // //                     layout: MediaQuery.of(context).size.width < 1000
// // // // //                         ? ResponsiveRowColumnType.COLUMN
// // // // //                         : ResponsiveRowColumnType.ROW,
// // // // //                     rowSpacing: 16,
// // // // //                     columnSpacing: 16,
// // // // //                     children: [
// // // // //                       ResponsiveRowColumnItem(
// // // // //                         rowFlex: 1,
// // // // //                         child: buildCardInformation(ConstStrings.FamilyInformation, [
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.MotherName + " :", nameController,
// // // // //                             Icons.people_alt_outlined, ConstStrings.MaritalStatus + " :", maritalController,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.healthStatuOfMother + " :", healthMotherController,
// // // // //                             Icons.people_alt_outlined, ConstStrings.NationalIDforMother + " :", nationalIdMotherController,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.FatherName + " :", fatherNameController,
// // // // //                             Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather + " :", healthFatherController,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.NationalIDforFather + " :", nationalIdFatherController,
// // // // //                             null, "", null,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.Provider + " :", providerNameController,
// // // // //                             Icons.people, ConstStrings.Kinship + " :", providerRelationController,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.person, ConstStrings.Guardian + " :", guardianNameController,
// // // // //                             Icons.people_alt_outlined, ConstStrings.Kinship + " :", guardianRelationController,
// // // // //                           ),
// // // // //                         ]),
// // // // //                       ),
// // // // //                       ResponsiveRowColumnItem(
// // // // //                         rowFlex: 1,
// // // // //                         child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
// // // // //                           const SizedBox(height: 20),
// // // // //                           formRowDouble(
// // // // //                             Icons.phone, ConstStrings.landlinePhoneNumber + " :", landlineController,
// // // // //                             Icons.call, ConstStrings.mobileNumberOfGuardian + " :", mobileController,
// // // // //                           ),
// // // // //                           const SizedBox(height: 60),
// // // // //                           formRowDouble(
// // // // //                             Icons.location_on, ConstStrings.PlaceOfResidence + " :", locationController,
// // // // //                             Icons.location_on, ConstStrings.sector + " :", sectorController,
// // // // //                           ),
// // // // //                           formRowDouble(
// // // // //                             Icons.house_outlined, ConstStrings.HousingStatus + " :", housingStatusController,
// // // // //                             Icons.house_outlined, ConstStrings.NatureHfHousing + " :", housingTypeController,
// // // // //                           ),
// // // // //                         ]),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                   const SizedBox(height: 80),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //             Positioned(
// // // // //               bottom: 16,
// // // // //               left: 16,
// // // // //               child: customButton(
// // // // //                 textColor: Colors.white,
// // // // //                 iconColor: Colors.white,
// // // // //                 color: ConstColors.orange,
// // // // //                 onPressed: () {
// // // // //                   // TODO: تنفيذ حفظ البيانات
// // // // //                   print("تم حفظ التعديلات");
// // // // //                 },
// // // // //                 text: ConstStrings.Confirmation,
// // // // //                 icon: Icons.check,
// // // // //               ),
// // // // //             )
// // // // //           ],
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // //
// // // // //   /// 🔧 تابع لإنشاء صف يحتوي على حقلي إدخال
// // // // //   Widget formRowDouble(
// // // // //       IconData icon1, String label1, TextEditingController controller1,
// // // // //       IconData? icon2, String label2, TextEditingController? controller2,
// // // // //       ) {
// // // // //     return Padding(
// // // // //       padding: const EdgeInsets.only(bottom: 16.0),
// // // // //       child: Row(
// // // // //         children: [
// // // // //           Expanded(
// // // // //             child: inputFormFieldWithIcon(
// // // // //               label: label1,
// // // // //               controller: controller1,
// // // // //               icon: icon1,
// // // // //               hint: label1,
// // // // //               validator: (_) => null,
// // // // //             ),
// // // // //           ),
// // // // //           const SizedBox(width: 16),
// // // // //           if (controller2 != null)
// // // // //             Expanded(
// // // // //               child: inputFormFieldWithIcon(
// // // // //                 label: label2,
// // // // //                 controller: controller2,
// // // // //                 icon: icon2 ?? Icons.edit,
// // // // //                 hint: label2,
// // // // //                 validator: (_) => null,
// // // // //               ),
// // // // //             ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // // // // // import 'package:flutter/material.dart';
// // // // // // // import 'package:kccd_web/component/components.dart';
// // // // // // // import 'package:kccd_web/constant/strings.dart';
// // // // // // // import 'package:responsive_framework/responsive_framework.dart';
// // // // // // //
// // // // // // // import '../../component/button_component.dart';
// // // // // // // import '../../component/card_component.dart';
// // // // // // // import '../../component/dialog_component.dart';
// // // // // // // import '../../component/tableComponents.dart';
// // // // // // // import '../../constant/colors.dart';
// // // // // // //
// // // // // // // class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
// // // // // // //   const SponsorshipAdminEditFamilyInformationScreen({super.key});
// // // // // // //
// // // // // // //   @override
// // // // // // //   State<SponsorshipAdminEditFamilyInformationScreen> createState() =>
// // // // // // //       _SponsorshipAdminEditFamilyInformationScreenState();
// // // // // // // }
// // // // // // //
// // // // // // // class _SponsorshipAdminEditFamilyInformationScreenState
// // // // // // //     extends State<SponsorshipAdminEditFamilyInformationScreen> {
// // // // // // //   final formKey = GlobalKey<FormState>();
// // // // // // //
// // // // // // //   // Text controllers
// // // // // // //   final TextEditingController motherNameController = TextEditingController();
// // // // // // //   final TextEditingController maritalStatus = TextEditingController();
// // // // // // //   final TextEditingController motherHealth = TextEditingController();
// // // // // // //   final TextEditingController motherID = TextEditingController();
// // // // // // //
// // // // // // //   final TextEditingController fatherNameController = TextEditingController();
// // // // // // //   final TextEditingController fatherHealth = TextEditingController();
// // // // // // //   final TextEditingController fatherID = TextEditingController();
// // // // // // //
// // // // // // //   final TextEditingController providerName = TextEditingController();
// // // // // // //   String? providerRelation;
// // // // // // //
// // // // // // //   final TextEditingController guardianName = TextEditingController();
// // // // // // //   String? guardianRelation;
// // // // // // //
// // // // // // //   final TextEditingController homePlaceController = TextEditingController();
// // // // // // //   final TextEditingController sectorController = TextEditingController();
// // // // // // //   String? housingStatus;
// // // // // // //   String? housingNature;
// // // // // // //   final TextEditingController mobileNumberController = TextEditingController();
// // // // // // //   final TextEditingController landlinePhoneController = TextEditingController();
// // // // // // //
// // // // // // //   List<Map<String, String>> children = [
// // // // // // //     {
// // // // // // //       'name': 'أحمد العبد الله',
// // // // // // //       'gender': 'ذكر',
// // // // // // //       'age': '10',
// // // // // // //       'grade': 'الخامس',
// // // // // // //       'type': 'داخلية',
// // // // // // //       'clothes': '100000',
// // // // // // //       'stationery': '50000',
// // // // // // //       'other': '20000',
// // // // // // //       'training': '10000',
// // // // // // //     }, {
// // // // // // //       'name': 'أحمد العبد الله',
// // // // // // //       'gender': 'ذكر',
// // // // // // //       'age': '10',
// // // // // // //       'grade': 'الخامس',
// // // // // // //       'type': 'داخلية',
// // // // // // //       'clothes': '100000',
// // // // // // //       'stationery': '50000',
// // // // // // //       'other': '20000',
// // // // // // //       'training': '10000',
// // // // // // //     }, {
// // // // // // //       'name': 'أحمد العبد الله',
// // // // // // //       'gender': 'ذكر',
// // // // // // //       'age': '10',
// // // // // // //       'grade': 'الخامس',
// // // // // // //       'type': 'داخلية',
// // // // // // //       'clothes': '100000',
// // // // // // //       'stationery': '50000',
// // // // // // //       'other': '20000',
// // // // // // //       'training': '10000',
// // // // // // //     }
// // // // // // //   ];
// // // // // // //
// // // // // // //   @override
// // // // // // //   Widget build(BuildContext context) {
// // // // // // //     return Directionality(
// // // // // // //       textDirection: TextDirection.rtl,
// // // // // // //       child: Scaffold(
// // // // // // //         appBar: AppBar(
// // // // // // //           title: const Text("تعديل معلومات العائلة"),
// // // // // // //         ),
// // // // // // //         body: Form(
// // // // // // //           key: formKey,
// // // // // // //           child: Padding(
// // // // // // //             padding: const EdgeInsets.all(16.0),
// // // // // // //             child: ListView(
// // // // // // //               children: [
// // // // // // //                 // ✅ معلومات العائلة
// // // // // // //                 ResponsiveRowColumn(
// // // // // // //                   layout: MediaQuery.of(context).size.width < 1000
// // // // // // //                       ? ResponsiveRowColumnType.COLUMN
// // // // // // //                       : ResponsiveRowColumnType.ROW,
// // // // // // //                   rowSpacing: 16,
// // // // // // //                   columnSpacing: 16,
// // // // // // //                   children: [
// // // // // // //                     ResponsiveRowColumnItem(
// // // // // // //                       rowFlex: 1,
// // // // // // //                       child: buildCardInformation(ConstStrings.FamilyInformation, [
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.MotherName,
// // // // // // //                           controller: motherNameController,
// // // // // // //                           icon: Icons.person,
// // // // // // //                           hint: "ادخل اسم الأم",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.MaritalStatus,
// // // // // // //                           options: ["متزوجة", "مطلقة", "أرملة"],
// // // // // // //                           selectedValue: ["متزوجة", "مطلقة", "أرملة"].contains(maritalStatus.text)
// // // // // // //                               ? maritalStatus.text : null,
// // // // // // //                           onChanged: (val) => setState(() => maritalStatus.text = val!),
// // // // // // //                         ),
// // // // // // //
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.healthStatuOfMother,
// // // // // // //                           options: ["جيدة", "مريضة", "متوفاة"],
// // // // // // //                           selectedValue: ["جيدة", "مريضة", "متوفاة"].contains(motherHealth)
// // // // // // //                           ?motherHealth.text : null,
// // // // // // //                           onChanged: (val) => setState(() => motherHealth.text = val!),
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.NationalIDforMother,
// // // // // // //                           controller: motherID,
// // // // // // //                           icon: Icons.numbers,
// // // // // // //                           hint: "ادخل الرقم الوطني",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.FatherName,
// // // // // // //                           controller: fatherNameController,
// // // // // // //                           icon: Icons.person,
// // // // // // //                           hint: "ادخل اسم الأب",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.healthStatuOfFather,
// // // // // // //                           options: ["جيدة", "مريض", "متوفى"],
// // // // // // //                           selectedValue: ["جيدة", "مريض", "متوفى"].contains(fatherHealth)
// // // // // // //                           ?fatherHealth.text :null,
// // // // // // //                           onChanged: (val) => setState(() => fatherHealth.text = val!),
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.NationalIDforFather,
// // // // // // //                           controller: fatherID,
// // // // // // //                           icon: Icons.numbers,
// // // // // // //                           hint: "ادخل الرقم الوطني",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.Provider,
// // // // // // //                           controller: providerName,
// // // // // // //                           icon: Icons.person,
// // // // // // //                           hint: "اسم المعيل",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.Kinship,
// // // // // // //                           options: ["عم", "خال", "جد", "أخ"],
// // // // // // //                           selectedValue: ["عم", "خال", "جد", "أخ"].contains(providerRelation)
// // // // // // //                           ?providerRelation :null,
// // // // // // //                           onChanged: (val) => setState(() => providerRelation = val),
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.Guardian,
// // // // // // //                           controller: guardianName,
// // // // // // //                           icon: Icons.person,
// // // // // // //                           hint: "اسم الوصي",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.Kinship,
// // // // // // //                           options: ["عم", "خال", "جد", "أخ"],
// // // // // // //                           selectedValue:["عم", "خال", "جد", "أخ"].contains(guardianRelation)
// // // // // // //                           ?guardianRelation :null,
// // // // // // //                           onChanged: (val) => setState(() => guardianRelation = val),
// // // // // // //                         ),
// // // // // // //                       ]),
// // // // // // //                     ),
// // // // // // //                     ResponsiveRowColumnItem(
// // // // // // //                       rowFlex: 1,
// // // // // // //                       child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.PlaceOfResidence,
// // // // // // //                           controller: homePlaceController,
// // // // // // //                           icon: Icons.location_on,
// // // // // // //                           hint: "ادخل العنوان",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.sector,
// // // // // // //                           controller: sectorController,
// // // // // // //                           icon: Icons.map,
// // // // // // //                           hint: "ادخل القطاع",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.HousingStatus,
// // // // // // //                           options: ["جيدة", "متوسطة", "سيئة"],
// // // // // // //                           selectedValue:  ["جيدة", "متوسطة", "سيئة"].contains(housingStatus)
// // // // // // //                           ?housingStatus :null,
// // // // // // //                           onChanged: (val) => setState(() => housingStatus = val),
// // // // // // //                         ),
// // // // // // //                         infoDropdownFormField(
// // // // // // //                           label: ConstStrings.NatureHfHousing,
// // // // // // //                           options: ["ملك", "إيجار", "استضافة"],
// // // // // // //                           selectedValue:  ["ملك", "إيجار", "استضافة"].contains(housingNature)
// // // // // // //                           ?housingNature:null,
// // // // // // //                           onChanged: (val) => setState(() => housingNature = val),
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.mobileNumberOfGuardian,
// // // // // // //                           controller: mobileNumberController,
// // // // // // //                           icon: Icons.phone_android,
// // // // // // //                           hint: "أدخل رقم الموبايل",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                         inputFormFieldWithIcon(
// // // // // // //                           label: ConstStrings.landlinePhoneNumber,
// // // // // // //                           controller: landlinePhoneController,
// // // // // // //                           icon: Icons.phone,
// // // // // // //                           hint: "أدخل الهاتف الأرضي",
// // // // // // //                           validator: (val) => val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // // //                         ),
// // // // // // //                       ]),
// // // // // // //                     ),
// // // // // // //                   ],
// // // // // // //                 ),
// // // // // // //
// // // // // // //                 const SizedBox(height: 30),
// // // // // // //                 const Align(
// // // // // // //                   alignment: Alignment.centerRight,
// // // // // // //                   child: Text(ConstStrings.children,
// // // // // // //                       style: TextStyle(
// // // // // // //                           fontSize: 20,
// // // // // // //                           fontWeight: FontWeight.bold,
// // // // // // //                           color: ConstColors.darkBlue)),
// // // // // // //                 ),
// // // // // // //                 const SizedBox(height: 12),
// // // // // // //
// // // // // // //                 // ✅ جدول الأطفال القابل للتعديل
// // // // // // //                 Column(
// // // // // // //                   children: children.asMap().entries.map((entry) {
// // // // // // //                     final index = entry.key;
// // // // // // //                     final child = entry.value;
// // // // // // //
// // // // // // //                     return Card(
// // // // // // //                       margin: const EdgeInsets.symmetric(vertical: 8),
// // // // // // //                       child: Padding(
// // // // // // //                         padding: const EdgeInsets.all(12.0),
// // // // // // //                         child: Column(
// // // // // // //                           children: [
// // // // // // //                             inputFormField(label: "الاسم", controller: TextEditingController(text: child['name'])),
// // // // // // //                             infoDropdownFormField(
// // // // // // //                               label: "الجنس",
// // // // // // //                               options: ["ذكر", "أنثى"],
// // // // // // //                               selectedValue: ["ذكر", "أنثى"].contains(child['gender'])
// // // // // // //                               ?child['gender']:null,
// // // // // // //                               onChanged: (val) => setState(() => children[index]['gender'] = val!),
// // // // // // //                             ),
// // // // // // //                             inputFormField(label: "العمر", controller: TextEditingController(text: child['age'])),
// // // // // // //                             inputFormField(label: "الصف", controller: TextEditingController(text: child['grade'])),
// // // // // // //                             inputFormField(label: "نوع الكفالة", controller: TextEditingController(text: child['type'])),
// // // // // // //                             inputFormField(label: "اللباس", controller: TextEditingController(text: child['clothes'])),
// // // // // // //                             inputFormField(label: "القرطاسية", controller: TextEditingController(text: child['stationery'])),
// // // // // // //                             inputFormField(label: "توزيعات أخرى", controller: TextEditingController(text: child['other'])),
// // // // // // //                             inputFormField(label: "الدورات", controller: TextEditingController(text: child['training'])),
// // // // // // //                           ],
// // // // // // //                         ),
// // // // // // //                       ),
// // // // // // //                     );
// // // // // // //                   }).toList(),
// // // // // // //                 ),
// // // // // // //
// // // // // // //                 const SizedBox(height: 30),
// // // // // // //                 Align(
// // // // // // //                   alignment: Alignment.bottomLeft,
// // // // // // //                   child: customButton(
// // // // // // //                     text: "حفظ",
// // // // // // //                     icon: Icons.save,
// // // // // // //                     iconColor: Colors.white,
// // // // // // //                     textColor: Colors.white,
// // // // // // //                     color: ConstColors.orange,
// // // // // // //                     onPressed: () {
// // // // // // //                       if (formKey.currentState!.validate()) {
// // // // // // //                         // ✅ هنا ترسل البيانات لـ API أو تطبعها
// // // // // // //                         print("بيانات تم التحقق منها بنجاح");
// // // // // // //                       }
// // // // // // //                     },
// // // // // // //                   ),
// // // // // // //                 ),
// // // // // // //                 const SizedBox(height: 80),
// // // // // // //               ],
// // // // // // //             ),
// // // // // // //           ),
// // // // // // //         ),
// // // // // // //       ),
// // // // // // //     );
// // // // // // //   }
// // // // // // // }
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:kccd_web/component/components.dart';
// // // // // // import 'package:kccd_web/constant/strings.dart';
// // // // // // import 'package:responsive_framework/responsive_framework.dart';
// // // // // // import '../../component/button_component.dart';
// // // // // // import '../../component/card_component.dart';
// // // // // // import '../../component/dialog_component.dart';
// // // // // // import '../../component/tableComponents.dart';
// // // // // // import '../../constant/colors.dart';
// // // // // //
// // // // // // class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
// // // // // //   @override
// // // // // //   State<SponsorshipAdminEditFamilyInformationScreen> createState() =>
// // // // // //       _SponsorshipAdminEditFamilyInformationScreenState();
// // // // // // }
// // // // // //
// // // // // // class _SponsorshipAdminEditFamilyInformationScreenState
// // // // // //     extends State<SponsorshipAdminEditFamilyInformationScreen> {
// // // // // //   final _formKey = GlobalKey<FormState>();
// // // // // //
// // // // // //   // معلومات العائلة
// // // // // //   final motherName = TextEditingController(text: "نسرين محمد");
// // // // // //   final motherNationalID = TextEditingController(text: "234567456789");
// // // // // //   final fatherName = TextEditingController(text: "محمد العبد الله");
// // // // // //   final fatherNationalID = TextEditingController(text: "23456789");
// // // // // //   final providerName = TextEditingController(text: "ربيع");
// // // // // //   final guardianName = TextEditingController(text: "نسرين محمد");
// // // // // //
// // // // // //   String? maritalStatus = "مطلقة";
// // // // // //   String? motherHealth = "جيدة";
// // // // // //   String? fatherHealth = "مريض";
// // // // // //   String? providerRelation = "عم";
// // // // // //   String? guardianRelation = "عم";
// // // // // //
// // // // // //   // السكن والتواصل
// // // // // //   final mobile = TextEditingController(text: "098898989");
// // // // // //   final landline = TextEditingController(text: "2345678");
// // // // // //   final homePlace = TextEditingController(text: "الكسوة - الشارع العام");
// // // // // //   final sectorController = TextEditingController(text: "1");
// // // // // //   String? housingStatus = "جيدة";
// // // // // //   String? housingNature = "ملك";
// // // // // //
// // // // // //   // الأطفال
// // // // // //   List<Map<String, TextEditingController>> children = [
// // // // // //     {
// // // // // //       "name": TextEditingController(text: "احمد العبد الله"),
// // // // // //       "gender": TextEditingController(text: "ذكر"),
// // // // // //       "age": TextEditingController(text: "10"),
// // // // // //       "grade": TextEditingController(text: "الخامس الاعدادي"),
// // // // // //       "type": TextEditingController(text: "داخلية"),
// // // // // //       "clothes": TextEditingController(text: "100.000 ل.س"),
// // // // // //       "stationery": TextEditingController(text: "100.000 ل.س"),
// // // // // //       "other": TextEditingController(text: "100.000 ل.س"),
// // // // // //       "training": TextEditingController(text: "100.000 ل.س"),
// // // // // //     }
// // // // // //   ];
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Directionality(
// // // // // //       textDirection: TextDirection.rtl,
// // // // // //       child: Scaffold(
// // // // // //         appBar: AppBar(
// // // // // //           title: Text("تعديل معلومات العائلة"),
// // // // // //           actions: [
// // // // // //             Padding(
// // // // // //               padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // // //               child: Center(
// // // // // //                 child: Text(
// // // // // //                   "${ConstStrings.TotalBalance} :  100,000,000 ل.س ",
// // // // // //                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ),
// // // // // //           ],
// // // // // //         ),
// // // // // //         body: Form(
// // // // // //           key: _formKey,
// // // // // //           child: Padding(
// // // // // //             padding: const EdgeInsets.all(16.0),
// // // // // //             child: ListView(
// // // // // //               children: [
// // // // // //                 ResponsiveRowColumn(
// // // // // //                   layout: MediaQuery.of(context).size.width < 1000
// // // // // //                       ? ResponsiveRowColumnType.COLUMN
// // // // // //                       : ResponsiveRowColumnType.ROW,
// // // // // //                   rowSpacing: 16,
// // // // // //                   columnSpacing: 16,
// // // // // //                   children: [
// // // // // //                     ResponsiveRowColumnItem(
// // // // // //                       rowFlex: 1,
// // // // // //                       child: buildCardInformation(
// // // // // //                         ConstStrings.FamilyInformation,
// // // // // //                         [
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: motherName,
// // // // // //                               label: ConstStrings.MotherName,
// // // // // //                               icon: Icons.person,
// // // // // //                               hint: "اسم الأم",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.MaritalStatus,
// // // // // //                             options: ["متزوجة", "مطلقة", "أرملة"],
// // // // // //                             selectedValue: maritalStatus,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => maritalStatus = val),
// // // // // //                           ),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.healthStatuOfMother,
// // // // // //                             options: ["جيدة", "مريضة", "متوفاة"],
// // // // // //                             selectedValue: motherHealth,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => motherHealth = val),
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: motherNationalID,
// // // // // //                               label: ConstStrings.NationalIDforMother,
// // // // // //                               icon: Icons.numbers,
// // // // // //                               hint: "الرقم الوطني",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: fatherName,
// // // // // //                               label: ConstStrings.FatherName,
// // // // // //                               icon: Icons.person,
// // // // // //                               hint: "اسم الأب",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.healthStatuOfFather,
// // // // // //                             options: ["جيدة", "مريض", "متوفى"],
// // // // // //                             selectedValue: fatherHealth,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => fatherHealth = val),
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: fatherNationalID,
// // // // // //                               label: ConstStrings.NationalIDforFather,
// // // // // //                               icon: Icons.numbers,
// // // // // //                               hint: "الرقم الوطني",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: providerName,
// // // // // //                               label: ConstStrings.Provider,
// // // // // //                               icon: Icons.person,
// // // // // //                               hint: "اسم المعيل",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.Kinship,
// // // // // //                             options: ["عم", "خال", "جد", "أخ"],
// // // // // //                             selectedValue: providerRelation,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => providerRelation = val),
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                               controller: guardianName,
// // // // // //                               label: ConstStrings.Guardian,
// // // // // //                               icon: Icons.person,
// // // // // //                               hint: "اسم الوصي",
// // // // // //                               validator: (val) =>
// // // // // //                               val!.isEmpty ? "الحقل مطلوب" : null),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.Kinship,
// // // // // //                             options: ["عم", "خال", "جد", "أخ"],
// // // // // //                             selectedValue: guardianRelation,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => guardianRelation = val),
// // // // // //                           ),
// // // // // //                         ],
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                     ResponsiveRowColumnItem(
// // // // // //                       rowFlex: 1,
// // // // // //                       child: buildCardInformation(
// // // // // //                         ConstStrings.ContactAndHousingInformation,
// // // // // //                         [
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                             controller: mobile,
// // // // // //                             label: ConstStrings.mobileNumberOfGuardian,
// // // // // //                             icon: Icons.phone_android,
// // // // // //                             hint: "أدخل رقم الموبايل",
// // // // // //                             validator: (val) =>
// // // // // //                             val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                             controller: landline,
// // // // // //                             label: ConstStrings.landlinePhoneNumber,
// // // // // //                             icon: Icons.phone,
// // // // // //                             hint: "أدخل الهاتف الأرضي",
// // // // // //                             validator: (val) =>
// // // // // //                             val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                             controller: homePlace,
// // // // // //                             label: ConstStrings.PlaceOfResidence,
// // // // // //                             icon: Icons.location_on,
// // // // // //                             hint: "أدخل مكان السكن",
// // // // // //                             validator: (val) =>
// // // // // //                             val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // //                           ),
// // // // // //                           inputFormFieldWithIcon(
// // // // // //                             controller: sectorController,
// // // // // //                             label: ConstStrings.sector,
// // // // // //                             icon: Icons.map,
// // // // // //                             hint: "أدخل القطاع",
// // // // // //                             validator: (val) =>
// // // // // //                             val!.isEmpty ? "الحقل مطلوب" : null,
// // // // // //                           ),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.HousingStatus,
// // // // // //                             options: ["جيدة", "متوسطة", "سيئة"],
// // // // // //                             selectedValue: housingStatus,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => housingStatus = val),
// // // // // //                           ),
// // // // // //                           infoDropdownFormField(
// // // // // //                             label: ConstStrings.NatureHfHousing,
// // // // // //                             options: ["ملك", "إيجار", "استضافة"],
// // // // // //                             selectedValue: housingNature,
// // // // // //                             onChanged: (val) =>
// // // // // //                                 setState(() => housingNature = val),
// // // // // //                           ),
// // // // // //                         ],
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ],
// // // // // //                 ),
// // // // // //                 const SizedBox(height: 30),
// // // // // //                 const Align(
// // // // // //                   alignment: Alignment.centerRight,
// // // // // //                   child: Text(
// // // // // //                     ConstStrings.children,
// // // // // //                     style: TextStyle(
// // // // // //                         fontSize: 20,
// // // // // //                         fontWeight: FontWeight.bold,
// // // // // //                         color: ConstColors.darkBlue),
// // // // // //                   ),
// // // // // //                 ),
// // // // // //                 const SizedBox(height: 12),
// // // // // //                 Column(
// // // // // //                   children: children.asMap().entries.map((entry) {
// // // // // //                     final index = entry.key;
// // // // // //                     final child = entry.value;
// // // // // //                     return Card(
// // // // // //                       color: Colors.grey.shade50,
// // // // // //                       margin: const EdgeInsets.symmetric(vertical: 10),
// // // // // //                       child: Padding(
// // // // // //                         padding: const EdgeInsets.all(16),
// // // // // //                         child: Column(
// // // // // //                           children: [
// // // // // //                             inputFormField(label: "الاسم", controller: child['name']!),
// // // // // //                             inputFormField(label: "الجنس", controller: child['gender']!),
// // // // // //                             inputFormField(label: "العمر", controller: child['age']!),
// // // // // //                             inputFormField(label: "الصف الدراسي", controller: child['grade']!),
// // // // // //                             inputFormField(label: "نوع الكفالة", controller: child['type']!),
// // // // // //                             inputFormField(label: "اللباس", controller: child['clothes']!),
// // // // // //                             inputFormField(label: "القرطاسية", controller: child['stationery']!),
// // // // // //                             inputFormField(label: "توزيعات أخرى", controller: child['other']!),
// // // // // //                             inputFormField(label: "دورات تدريبية", controller: child['training']!),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     );
// // // // // //                   }).toList(),
// // // // // //                 ),
// // // // // //                 const SizedBox(height: 40),
// // // // // //                 Align(
// // // // // //                   alignment: Alignment.centerLeft,
// // // // // //                   child: customButton(
// // // // // //                     icon: Icons.check,
// // // // // //                     text: "حفظ التعديلات",
// // // // // //                     onPressed: () {
// // // // // //                       if (_formKey.currentState!.validate()) {
// // // // // //                         // TODO: send data to API
// // // // // //                         print("تم الحفظ");
// // // // // //                       }
// // // // // //                     },
// // // // // //                     color: ConstColors.orange,
// // // // // //                     textColor: Colors.white,
// // // // // //                     iconColor: Colors.white,
// // // // // //                   ),
// // // // // //                 )
// // // // // //               ],
// // // // // //             ),
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // import 'package:flutter/material.dart';
// // // // import 'package:responsive_framework/responsive_framework.dart';
// // // // import '../../component/button_component.dart';
// // // // import '../../component/card_component.dart';
// // // // import '../../component/tableComponents.dart';
// // // // import '../../constant/colors.dart';
// // // // import '../../constant/strings.dart';
// // // //
// // // // class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
// // // //   const SponsorshipAdminEditFamilyInformationScreen({super.key});
// // // //
// // // //   @override
// // // //   State<SponsorshipAdminEditFamilyInformationScreen> createState() => _SponsorshipAdminEditFamilyInformationScreenState();
// // // // }
// // // //
// // // // class _SponsorshipAdminEditFamilyInformationScreenState extends State<SponsorshipAdminEditFamilyInformationScreen> {
// // // //   final _formKey = GlobalKey<FormState>();
// // // //
// // // //   // قيم أولية للتعديل
// // // //   String maritalStatus = 'مطلقة';
// // // //   String motherHealth = 'جيدة';
// // // //   String fatherHealth = 'مريض';
// // // //   String kinship = 'عم';
// // // //   String sector = '1';
// // // //   String housingStatus = 'جيدة';
// // // //   String housingNature = 'إيجار';
// // // //   String gender = 'ذكر';
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Directionality(
// // // //       textDirection: TextDirection.rtl,
// // // //       child: Scaffold(
// // // //         appBar: AppBar(
// // // //           title: Text("تعديل معلومات العائلة"),
// // // //         ),
// // // //         body: Form(
// // // //           key: _formKey,
// // // //           child: ListView(
// // // //             padding: const EdgeInsets.all(16),
// // // //             children: [
// // // //               ResponsiveRowColumn(
// // // //                 layout: MediaQuery.of(context).size.width < 1000
// // // //                     ? ResponsiveRowColumnType.COLUMN
// // // //                     : ResponsiveRowColumnType.ROW,
// // // //                 rowSpacing: 16,
// // // //                 columnSpacing: 16,
// // // //                 children: [
// // // //                   ResponsiveRowColumnItem(
// // // //                     rowFlex: 1,
// // // //                     child: buildCardInformation(ConstStrings.FamilyInformation, [
// // // //                       buildInputRow(Icons.person, ConstStrings.MotherName, TextFormField(initialValue: "نسرين محمد")),
// // // //                       buildDropdownRow(Icons.people_alt_outlined, ConstStrings.MaritalStatus, maritalStatus, ['متزوجة', 'مطلقة', 'أرملة'], (value) => setState(() => maritalStatus = value!)),
// // // //                       buildDropdownRow(Icons.favorite, ConstStrings.healthStatuOfMother, motherHealth, ['جيدة', 'مريضة'], (value) => setState(() => motherHealth = value!)),
// // // //                       buildTextFieldRow(Icons.badge, ConstStrings.NationalIDforMother, "234567456789"),
// // // //                       buildTextFieldRow(Icons.person, ConstStrings.FatherName, "محمد العبد الله"),
// // // //                       buildDropdownRow(Icons.favorite, ConstStrings.healthStatuOfFather, fatherHealth, ['جيدة', 'مريض'], (value) => setState(() => fatherHealth = value!)),
// // // //                       buildTextFieldRow(Icons.badge, ConstStrings.NationalIDforFather, "23456789"),
// // // //                       buildTextFieldRow(Icons.person, ConstStrings.Provider, "ربيع"),
// // // //                       buildDropdownRow(Icons.family_restroom, ConstStrings.Kinship, kinship, ['أب', 'أم', 'جد', 'عم'], (value) => setState(() => kinship = value!)),
// // // //                     ]),
// // // //                   ),
// // // //                   ResponsiveRowColumnItem(
// // // //                     rowFlex: 1,
// // // //                     child: buildCardInformation(ConstStrings.ContactAndHousingInformation, [
// // // //                       buildTextFieldRow(Icons.phone, ConstStrings.landlinePhoneNumber, "2345678"),
// // // //                       buildTextFieldRow(Icons.call, ConstStrings.mobileNumberOfGuardian, "098898989"),
// // // //                       buildTextFieldRow(Icons.location_on, ConstStrings.PlaceOfResidence, "الكسوة - الشارع العام"),
// // // //                       buildDropdownRow(Icons.map, ConstStrings.sector, sector, ['1', '2', '3'], (value) => setState(() => sector = value!)),
// // // //                       buildDropdownRow(Icons.house, ConstStrings.HousingStatus, housingStatus, ['جيدة', 'متوسطة', 'سيئة'], (value) => setState(() => housingStatus = value!)),
// // // //                       buildDropdownRow(Icons.home, ConstStrings.NatureHfHousing, housingNature, ['ملك', 'إيجار', 'مشترك'], (value) => setState(() => housingNature = value!)),
// // // //                     ]),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //
// // // //               const SizedBox(height: 24),
// // // //               Text("معلومات الأطفال", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue)),
// // // //               const SizedBox(height: 12),
// // // //               buildChildForm(),
// // // //               buildChildForm(),
// // // //               buildChildForm(),
// // // //
// // // //               const SizedBox(height: 40),
// // // //               Align(
// // // //                 alignment: Alignment.bottomLeft,
// // // //                 child: customButton(
// // // //                   text: "حفظ التعديلات",
// // // //                   icon: Icons.save,
// // // //                   color: ConstColors.orange,
// // // //                   textColor: Colors.white,
// // // //                   iconColor: Colors.white,
// // // //                   onPressed: () {
// // // //                     if (_formKey.currentState!.validate()) {
// // // //                       // حفظ التعديلات
// // // //                       // Navigator.pop(context); أو أي منطق تريده
// // // //                     }
// // // //                   },
// // // //                 ),
// // // //               )
// // // //             ],
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //
// // // //   Widget buildChildForm() {
// // // //     return Column(
// // // //       children: [
// // // //         buildInputRow(Icons.person, "اسم الطفل", TextFormField(initialValue: "أحمد العبد الله")),
// // // //         buildDropdownRow(Icons.male, "الجنس", gender, ["ذكر", "أنثى"], (val) => setState(() => gender = val!)),
// // // //         buildTextFieldRow(Icons.numbers, "العمر", "10"),
// // // //         buildTextFieldRow(Icons.school, "الصف", "الخامس الإعدادي"),
// // // //         buildTextFieldRow(Icons.volunteer_activism, "نوع الكفالة", "داخلية"),
// // // //         buildTextFieldRow(Icons.checkroom, "الملابس", "100,000 ل.س"),
// // // //         buildTextFieldRow(Icons.menu_book, "القرطاسية", "100,000 ل.س"),
// // // //         buildTextFieldRow(Icons.cast_for_education, "الدورات", "100,000 ل.س"),
// // // //         buildTextFieldRow(Icons.card_giftcard, "توزيعات أخرى", "100,000 ل.س"),
// // // //       ],
// // // //     );
// // // //   }
// // // // }
// // // import 'package:flutter/material.dart';
// // // import 'package:responsive_framework/responsive_framework.dart';
// // //
// // // class SponsorshipAdminEditFamilyInformationScreen extends StatelessWidget {
// // //   const SponsorshipAdminEditFamilyInformationScreen({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final List<String> socialStatuses = ['متزوجة', 'أرملة', 'مطلقة'];
// // //     final List<String> healthStatuses = ['جيدة', 'متوسطة', 'سيئة'];
// // //     final List<String> housingTypes = ['إيجار', 'ملك', 'ضيافة', 'أخرى'];
// // //     final List<String> housingStates = ['صالح للسكن', 'غير صالح', 'بحاجة ترميم'];
// // //     final List<String> sectors = ['عام', 'خاص', 'حكومي', 'لا يعمل'];
// // //
// // //     return Directionality(
// // //       textDirection: TextDirection.rtl,
// // //       child: Scaffold(
// // //         appBar: AppBar(title: const Text('تعديل معلومات العائلة')),
// // //         body: Padding(
// // //           padding: const EdgeInsets.all(16.0),
// // //           child: Column(
// // //             children: [
// // //               Expanded(
// // //                 child: SingleChildScrollView(
// // //                   child: Wrap(
// // //                     runSpacing: 16,
// // //                     spacing: 16,
// // //                     children: [
// // //                       _buildTextField(label: 'اسم الأم'),
// // //                       _buildDropdown(label: 'الحالة الاجتماعية للأم', items: socialStatuses),
// // //                       _buildDropdown(label: 'الحالة الصحية للأم', items: healthStatuses),
// // //                       _buildDropdown(label: 'الحالة الصحية للأب', items: healthStatuses),
// // //                       _buildTextField(label: 'الرقم الوطني للأم'),
// // //                       _buildTextField(label: 'الرقم الوطني للأب'),
// // //                       _buildTextField(label: 'اسم المعيل'),
// // //                       _buildTextField(label: 'صلة القرابة'),
// // //                       _buildDropdown(label: 'القطاع', items: sectors),
// // //                       _buildDropdown(label: 'حالة السكن', items: housingStates),
// // //                       _buildDropdown(label: 'طبيعة السكن', items: housingTypes),
// // //                       _buildTextField(label: 'عدد الغرف'),
// // //                       _buildTextField(label: 'عدد الأفراد'),
// // //                       _buildTextField(label: 'اسم المدينة'),
// // //                       _buildTextField(label: 'اسم الحي'),
// // //                       _buildTextField(label: 'رقم الهاتف'),
// // //                       _buildTextField(label: 'العنوان'),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 16),
// // //               Align(
// // //                 alignment: Alignment.bottomLeft,
// // //                 child: ElevatedButton(
// // //                   onPressed: () {},
// // //                   child: const Text('تعديل'),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildTextField({required String label}) {
// // //     return SizedBox(
// // //       width: 300,
// // //       child: TextFormField(
// // //         decoration: InputDecoration(
// // //           labelText: label,
// // //           border: const OutlineInputBorder(),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildDropdown({required String label, required List<String> items}) {
// // //     return SizedBox(
// // //       width: 300,
// // //       child: DropdownButtonFormField<String>(
// // //         decoration: InputDecoration(
// // //           labelText: label,
// // //           border: const OutlineInputBorder(),
// // //         ),
// // //         items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
// // //         onChanged: (value) {},
// // //       ),
// // //     );
// // //   }
// // // }
// // import 'package:flutter/material.dart';
// // import 'package:responsive_framework/responsive_framework.dart';
// // import '../../component/button_component.dart';
// // import '../../component/card_component.dart';
// // import '../../component/tableComponents.dart';
// // import '../../constant/colors.dart';
// // import '../../constant/strings.dart';
// //
// // class SponsorshipAdminEditFamilyInformationScreen extends StatelessWidget {
// //   const SponsorshipAdminEditFamilyInformationScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Directionality(
// //       textDirection: TextDirection.rtl,
// //       child: Scaffold(
// //         appBar: AppBar(
// //           title: const Text("تعديل معلومات العائلة "),
// //         ),
// //         body: Stack(
// //           children: [
// //             Padding(
// //               padding: const EdgeInsets.all(16.0),
// //               child: ListView(
// //                 children: [
// //                   ResponsiveRowColumn(
// //                     layout: MediaQuery.of(context).size.width < 1000
// //                         ? ResponsiveRowColumnType.COLUMN
// //                         : ResponsiveRowColumnType.ROW,
// //                     rowSpacing: 16,
// //                     columnSpacing: 16,
// //                     children: [
// //                       ResponsiveRowColumnItem(
// //                         rowFlex: 1,
// //                         child: buildCardInformation(
// //                           ConstStrings.FamilyInformation,
// //                           [
// //                             formRowDouble(context, ConstStrings.MotherName, ConstStrings.MaritalStatus),
// //                             formRowDouble(context, ConstStrings.healthStatuOfMother, ConstStrings.NationalIDforMother),
// //                             formRowDouble(context, ConstStrings.FatherName, ConstStrings.healthStatuOfFather),
// //                             formRowDouble(context, ConstStrings.NationalIDforFather, ""),
// //                             formRowDouble(context, ConstStrings.Provider, ConstStrings.Kinship),
// //                             formRowDouble(context, ConstStrings.Guardian, ConstStrings.Kinship),
// //                           ],
// //                         ),
// //                       ),
// //                       ResponsiveRowColumnItem(
// //                         rowFlex: 1,
// //                         child: buildCardInformation(
// //                           ConstStrings.ContactAndHousingInformation,
// //                           [
// //                             formRowDouble(context, ConstStrings.landlinePhoneNumber, ConstStrings.mobileNumberOfGuardian),
// //                             const SizedBox(height: 60),
// //                             formRowDouble(context, ConstStrings.PlaceOfResidence, ConstStrings.sector),
// //                             formRowDouble(context, ConstStrings.HousingStatus, ConstStrings.NatureHfHousing),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 30),
// //                   const Align(
// //                     alignment: Alignment.centerRight,
// //                     child: Text(
// //                       ConstStrings.children,
// //                       style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
// //                     ),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   buildDynamicChildrenTable(
// //                     headers: [
// //                       headerCellForChildrenTable(ConstStrings.childName, Icons.person),
// //                       headerCellForChildrenTable(ConstStrings.Gender, Icons.person),
// //                       headerCellForChildrenTable(ConstStrings.age, Icons.badge),
// //                       headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
// //                       headerCellForChildrenTable(ConstStrings.Type_of_sponsorship, Icons.volunteer_activism_outlined),
// //                       headerCellForChildrenTable(ConstStrings.ClothingAndShoes, Icons.checkroom),
// //                       headerCellForChildrenTable(ConstStrings.Stationery, Icons.menu_book),
// //                       headerCellForChildrenTable(ConstStrings.OtherDistributions, Icons.volunteer_activism),
// //                       headerCellForChildrenTable(ConstStrings.TrainingCourses, Icons.cast_for_education),
// //                     ],
// //                     data: [
// //                       {}, // Placeholder for dynamic editing rows
// //                     ],
// //                     rowBuilder: (child) => [
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                       editableCell(),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 80),
// //                 ],
// //               ),
// //             ),
// //             Positioned(
// //               bottom: 16,
// //               left: 16,
// //               child: customButton(
// //                 textColor: Colors.white,
// //                 iconColor: Colors.white,
// //                 color: ConstColors.orange,
// //                 onPressed: () {},
// //                 text: 'حفظ التعديلات ',
// //                 icon: Icons.save,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget formRowDouble(BuildContext context, String label1, String label2) {
// //     return Row(
// //       children: [
// //         Expanded(child: formField(label1)),
// //         const SizedBox(width: 16),
// //         if (label2.isNotEmpty) Expanded(child: formField(label2)),
// //       ],
// //     );
// //   }
// //
// //   Widget formField(String label) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
// //         const SizedBox(height: 4),
// //         TextFormField(
// //           decoration: InputDecoration(
// //             hintText: label,
// //
// //             border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// //
// //   Widget editableCell() {
// //     return Container(
// //       width: 170,
// //       padding: const EdgeInsets.symmetric(horizontal: 8),
// //       child: TextFormField(
// //         decoration: const InputDecoration(
// //           border: OutlineInputBorder(),
// //           isDense: true,
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:responsive_framework/responsive_framework.dart';
// import '../../component/button_component.dart';
// import '../../component/card_component.dart';
// import '../../component/tableComponents.dart';
// import '../../constant/colors.dart';
// import '../../constant/strings.dart';
//
// class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
//   const SponsorshipAdminEditFamilyInformationScreen({super.key});
//
//   @override
//   State<SponsorshipAdminEditFamilyInformationScreen> createState() =>
//       _SponsorshipAdminEditFamilyInformationScreenState();
// }
//
// class _SponsorshipAdminEditFamilyInformationScreenState
//     extends State<SponsorshipAdminEditFamilyInformationScreen> {
//   final Map<String, TextEditingController> controllers = {};
//   final List<List<TextEditingController>> childrenControllers = [];
//
//   @override
//   void initState() {
//     super.initState();
//     // الحقول الرئيسية
//     for (String label in [
//       ConstStrings.MotherName,
//       ConstStrings.MaritalStatus,
//       ConstStrings.healthStatuOfMother,
//       ConstStrings.NationalIDforMother,
//       ConstStrings.FatherName,
//       ConstStrings.healthStatuOfFather,
//       ConstStrings.NationalIDforFather,
//       ConstStrings.Provider,
//       ConstStrings.Kinship,
//       ConstStrings.Guardian,
//       ConstStrings.landlinePhoneNumber,
//       ConstStrings.mobileNumberOfGuardian,
//       ConstStrings.PlaceOfResidence,
//       ConstStrings.sector,
//       ConstStrings.HousingStatus,
//       ConstStrings.NatureHfHousing,
//     ]) {
//       controllers[label] = TextEditingController();
//     }
//
//     // طفل واحد كبداية (يمكن لاحقًا دعم إضافة أطفال آخرين)
//     childrenControllers.add(List.generate(9, (_) => TextEditingController()));
//   }
//
//   @override
//   void dispose() {
//     for (var c in controllers.values) {
//       c.dispose();
//     }
//     for (var list in childrenControllers) {
//       for (var c in list) {
//         c.dispose();
//       }
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("تعديل معلومات العائلة "),
//         ),
//         body: Stack(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: ListView(
//                 children: [
//                   ResponsiveRowColumn(
//                     layout: MediaQuery.of(context).size.width < 1000
//                         ? ResponsiveRowColumnType.COLUMN
//                         : ResponsiveRowColumnType.ROW,
//                     rowSpacing: 16,
//                     columnSpacing: 16,
//                     children: [
//                       ResponsiveRowColumnItem(
//                         rowFlex: 1,
//                         child: buildCardInformation(
//                           ConstStrings.FamilyInformation,
//                           [
//                             formRowDouble(context, ConstStrings.MotherName,
//                                 ConstStrings.MaritalStatus),
//                             formRowDouble(context,
//                                 ConstStrings.healthStatuOfMother, ConstStrings.NationalIDforMother),
//                             formRowDouble(context, ConstStrings.FatherName,
//                                 ConstStrings.healthStatuOfFather),
//                             formRowDouble(
//                                 context, ConstStrings.NationalIDforFather, ""),
//                             formRowDouble(
//                                 context, ConstStrings.Provider, ConstStrings.Kinship),
//                             formRowDouble(
//                                 context, ConstStrings.Guardian, ConstStrings.Kinship),
//                           ],
//                         ),
//                       ),
//                       ResponsiveRowColumnItem(
//                         rowFlex: 1,
//                         child: buildCardInformation(
//                           ConstStrings.ContactAndHousingInformation,
//                           [
//                             formRowDouble(context,
//                                 ConstStrings.landlinePhoneNumber, ConstStrings.mobileNumberOfGuardian),
//                             const SizedBox(height: 60),
//                             formRowDouble(context, ConstStrings.PlaceOfResidence,
//                                 ConstStrings.sector),
//                             formRowDouble(context, ConstStrings.HousingStatus,
//                                 ConstStrings.NatureHfHousing),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 30),
//                   const Align(
//                     alignment: Alignment.centerRight,
//                     child: Text(
//                       ConstStrings.children,
//                       style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: ConstColors.darkBlue),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   buildDynamicChildrenTable(
//                     headers: [
//                       headerCellForChildrenTable(
//                           ConstStrings.childName, Icons.person),
//                       headerCellForChildrenTable(
//                           ConstStrings.Gender, Icons.person),
//                       headerCellForChildrenTable(
//                           ConstStrings.age, Icons.badge),
//                       headerCellForChildrenTable(
//                           ConstStrings.classroom, Icons.school),
//                       headerCellForChildrenTable(ConstStrings.Type_of_sponsorship,
//                           Icons.volunteer_activism_outlined),
//                       headerCellForChildrenTable(
//                           ConstStrings.ClothingAndShoes, Icons.checkroom),
//                       headerCellForChildrenTable(
//                           ConstStrings.Stationery, Icons.menu_book),
//                       headerCellForChildrenTable(
//                           ConstStrings.OtherDistributions,
//                           Icons.volunteer_activism),
//                       headerCellForChildrenTable(ConstStrings.TrainingCourses,
//                           Icons.cast_for_education),
//                     ],
//                     data: [{}],
//                     rowBuilder: (child) => childrenControllers[0]
//                         .map((controller) => editableCell(controller))
//                         .toList(),
//                   ),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//             Positioned(
//               bottom: 16,
//               left: 16,
//               child: customButton(
//                 textColor: Colors.white,
//                 iconColor: Colors.white,
//                 color: ConstColors.orange,
//                 onPressed: () {
//                   showDialog(
//                     context: context,
//                     builder: (_) => AlertDialog(
//                       title: const Text("تأكيد الحفظ"),
//                       content: const Text("هل أنت متأكد من حفظ التعديلات؟"),
//                       actions: [
//                         TextButton(
//                           onPressed: () => Navigator.pop(context),
//                           child: const Text("إلغاء"),
//                         ),
//                         ElevatedButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                             saveData();
//                           },
//                           child: const Text("تأكيد"),
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//                 text: 'حفظ التعديلات ',
//                 icon: Icons.save,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget formRowDouble(BuildContext context, String label1, String label2) {
//     return Row(
//       children: [
//         Expanded(child: formField(label1)),
//         const SizedBox(width: 16),
//         if (label2.isNotEmpty) Expanded(child: formField(label2)),
//       ],
//     );
//   }
//
//   Widget formField(String label) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
//         const SizedBox(height: 4),
//         TextFormField(
//           controller: controllers[label],
//           decoration: InputDecoration(
//             hintText: label,
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget editableCell(TextEditingController controller) {
//     return Container(
//       width: 170,
//       padding: const EdgeInsets.symmetric(horizontal: 8),
//       child: TextFormField(
//         controller: controller,
//         decoration: const InputDecoration(
//           border: OutlineInputBorder(),
//           isDense: true,
//         ),
//       ),
//     );
//   }
//
//   void saveData() {
//     // طباعة البيانات في الـ console
//     print("بيانات العائلة:");
//     controllers.forEach((key, controller) {
//       print("$key: ${controller.text}");
//     });
//
//     print("بيانات الأطفال:");
//     for (int i = 0; i < childrenControllers.length; i++) {
//       print("طفل ${i + 1}:");
//       for (int j = 0; j < childrenControllers[i].length; j++) {
//         print("حقل $j: ${childrenControllers[i][j].text}");
//       }
//     }
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("تم حفظ التعديلات بنجاح")),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminEditFamilyInformationScreen extends StatefulWidget {
  final Map<String, String> familyData;
  final List<List<String>> childrenData;

  const SponsorshipAdminEditFamilyInformationScreen({
    super.key,
    required this.familyData,
    required this.childrenData,
  });

  @override
  State<SponsorshipAdminEditFamilyInformationScreen> createState() =>
      _SponsorshipAdminEditFamilyInformationScreenState();
}

class _SponsorshipAdminEditFamilyInformationScreenState extends State<SponsorshipAdminEditFamilyInformationScreen> {
  final Map<String, TextEditingController> controllers = {};
  final List<List<TextEditingController>> childrenControllers = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // إنشاء الكنترولرز الرئيسية
    for (String label in [
      ConstStrings.MotherName,
      ConstStrings.MaritalStatus,
      ConstStrings.healthStatuOfMother,
      ConstStrings.NationalIDforMother,
      ConstStrings.FatherName,
      ConstStrings.healthStatuOfFather,
      ConstStrings.NationalIDforFather,
      ConstStrings.Provider,
      ConstStrings.Kinship,
      ConstStrings.Guardian,
      ConstStrings.landlinePhoneNumber,
      ConstStrings.mobileNumberOfGuardian,
      ConstStrings.PlaceOfResidence,
      ConstStrings.sector,
      ConstStrings.HousingStatus,
      ConstStrings.NatureHfHousing,
    ]) {
      controllers[label] = TextEditingController(
        text: widget.familyData[label] ?? "",
      );
    }

    // تعبئة بيانات الأطفال
    for (var child in widget.childrenData) {
      final childControllers = List.generate(
        child.length,
            (index) => TextEditingController(text: child[index]),
      );
      childrenControllers.add(childControllers);
    }


    // إذا ما في أطفال، أضف واحد فارغ على الأقل
    if (childrenControllers.isEmpty) {
      childrenControllers.add(List.generate(9, (_) => TextEditingController()));
    }
  }


  void validateAndSave() {
    if (_formKey.currentState!.validate()) {
      saveData();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("يرجى تعبئة جميع الحقول المطلوبة")),
      );
    }
  }

  Widget formField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controllers[label],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget editableCell(TextEditingController controller) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'مطلوب';
          }
          return null;
        },
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }


  @override
  void dispose() {
    for (var c in controllers.values) {
      c.dispose();
    }
    for (var list in childrenControllers) {
      for (var c in list) {
        c.dispose();
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("تعديل معلومات العائلة "),
        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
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
                          child: buildCardInformation(
                            ConstStrings.FamilyInformation,
                            [
                              formRowDouble(context, ConstStrings.MotherName,
                                  ConstStrings.MaritalStatus),
                              formRowDouble(context,
                                  ConstStrings.healthStatuOfMother, ConstStrings.NationalIDforMother),
                              formRowDouble(context, ConstStrings.FatherName,
                                  ConstStrings.healthStatuOfFather),
                              formRowDouble(
                                  context, ConstStrings.NationalIDforFather, ""),
                              formRowDouble(
                                  context, ConstStrings.Provider, ConstStrings.Kinship),
                              formRowDouble(
                                  context, ConstStrings.Guardian, ConstStrings.Kinship),
                            ],
                          ),
                        ),
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: buildCardInformation(
                            ConstStrings.ContactAndHousingInformation,
                            [
                              formRowDouble(context,
                                  ConstStrings.landlinePhoneNumber, ConstStrings.mobileNumberOfGuardian),
                              const SizedBox(height: 60),
                              formRowDouble(context, ConstStrings.PlaceOfResidence,
                                  ConstStrings.sector),
                              formRowDouble(context, ConstStrings.HousingStatus,
                                  ConstStrings.NatureHfHousing),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        ConstStrings.children,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ConstColors.darkBlue),
                      ),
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
                      data: List.generate(childrenControllers.length, (index) => {'index': index.toString()}),
                      rowBuilder: (child) {
                        final index = int.parse(child['index']!); // لأنها String
                        return childrenControllers[index]
                            .map((controller) => editableCell(controller))
                            .toList();
                      },

                    ),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              child: customButton(
                textColor: Colors.white,
                iconColor: Colors.white,
                color: ConstColors.orange,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("تأكيد الحفظ"),
                      content: const Text("هل أنت متأكد من حفظ التعديلات؟"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("إلغاء"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            validateAndSave(); // التحقق قبل الحفظ
                          },
                          child: const Text("تأكيد"),
                        ),
                      ],
                    ),
                  );
                },
                text: 'حفظ التعديلات ',
                icon: Icons.save,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget formRowDouble(BuildContext context, String label1, String label2) {
    return Row(
      children: [
        Expanded(child: formField(label1)),
        const SizedBox(width: 16),
        if (label2.isNotEmpty) Expanded(child: formField(label2)),
      ],
    );
  }



  void saveData() {
    // طباعة البيانات في الـ console
    print("بيانات العائلة:");
    controllers.forEach((key, controller) {
      print("$key: ${controller.text}");
    });

    print("بيانات الأطفال:");
    for (int i = 0; i < childrenControllers.length; i++) {
      print("طفل ${i + 1}:");
      for (int j = 0; j < childrenControllers[i].length; j++) {
        print("حقل $j: ${childrenControllers[i][j].text}");
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم حفظ التعديلات بنجاح")),
    );
  }
}
