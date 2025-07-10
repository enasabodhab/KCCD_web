// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../../component/card_component.dart';
//
// class CompareFamilyInfoScreen extends StatelessWidget {
//   final FamilyData oldData;
//   final FamilyData newData;
//
//   const CompareFamilyInfoScreen({super.key, required this.oldData, required this.newData});
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(title: const Text("مقارنة معلومات العائلة")),
//         body: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             children: [
//               // ✅ القسم الأيمن: قبل التعديل
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text("قبل التعديل", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 12),
//                     _buildFamilySection(oldData),
//                   ],
//                 ),
//               ),
//
//               const VerticalDivider(width: 32, thickness: 1),
//
//               // ✅ القسم الأيسر: بعد التعديل
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text("بعد التعديل", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 12),
//
//                     _buildFamilySection(newData),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ✅ تابع لعرض أقسام المعلومات
//   Widget _buildFamilySection(FamilyData data) {
//     return Column(
//       children: [
//         buildInfoCard(
//           title: "معلومات العائلة",
//           icon: Icons.family_restroom,
//           children: [
//             buildInfoRow(Icons.person, "اسم الأم", data.motherName),
//             buildInfoRow(Icons.person, "اسم الأب", data.fatherName),
//             buildInfoRow(Icons.favorite, "الحالة الاجتماعية", data.maritalStatus),
//             buildInfoRow(Icons.favorite, "حالة الأم الصحية", data.healthStatusMother),
//             buildInfoRow(Icons.favorite, "حالة الأب الصحية", data.healthStatusFather),
//             buildInfoRow(Icons.numbers, "رقم الأم", data.nationalIdMother),
//             buildInfoRow(Icons.numbers, "رقم الأب", data.nationalIdFather),
//           ],
//         ),
//         const SizedBox(height: 16),
//         buildInfoCard(
//           title: "معلومات التواصل",
//           icon: Icons.phone,
//           children: [
//             buildInfoRow(Icons.phone, "الهاتف الأرضي", data.landline),
//             buildInfoRow(Icons.phone_android, "جوال المعيل", data.mobile),
//           ],
//         ),
//         const SizedBox(height: 16),
//         buildInfoCard(
//           title: "المعيل والوصي",
//           icon: Icons.people,
//           children: [
//             buildInfoRow(Icons.person, "المعيل", data.provider),
//             buildInfoRow(Icons.people, "صلة المعيل", data.providerRelation),
//             buildInfoRow(Icons.person, "الوصي", data.guardian),
//             buildInfoRow(Icons.people, "صلة الوصي", data.guardianRelation),
//           ],
//         ),
//         const SizedBox(height: 16),
//         buildInfoCard(
//           title: "معلومات السكن",
//           icon: Icons.house,
//           children: [
//             buildInfoRow(Icons.location_on, "مكان الإقامة", data.residence),
//             buildInfoRow(Icons.location_city, "القطاع", data.sector),
//             buildInfoRow(Icons.home, "وضع السكن", data.housingStatus),
//             buildInfoRow(Icons.home_work, "طبيعة السكن", data.housingType),
//           ],
//         ),
//       ],
//     );
//   }
// }
// class FamilyData {
//   final String motherName;
//   final String fatherName;
//   final String maritalStatus;
//   final String healthStatusMother;
//   final String healthStatusFather;
//   final String nationalIdMother;
//   final String nationalIdFather;
//   final String landline;
//   final String mobile;
//   final String provider;
//   final String providerRelation;
//   final String guardian;
//   final String guardianRelation;
//   final String residence;
//   final String sector;
//   final String housingStatus;
//   final String housingType;
//
//   FamilyData({
//     required this.motherName,
//     required this.fatherName,
//     required this.maritalStatus,
//     required this.healthStatusMother,
//     required this.healthStatusFather,
//     required this.nationalIdMother,
//     required this.nationalIdFather,
//     required this.landline,
//     required this.mobile,
//     required this.provider,
//     required this.providerRelation,
//     required this.guardian,
//     required this.guardianRelation,
//     required this.residence,
//     required this.sector,
//     required this.housingStatus,
//     required this.housingType,
//   });
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../component/card_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/strings.dart';

class FamilyComparisonScreen extends StatelessWidget {
  final FamilyData oldFamily;
  final FamilyData newFamily;

   FamilyComparisonScreen({
    super.key,
    required this.oldFamily,
    required this.newFamily,
  });
  final List<String> _childrenKeys = [
    "اسم الطفل",
    "الجنس",
    "العمر",
    "الصف",
    "نوع الكفالة",
    "الملابس",
    "القرطاسية",
    "توزيعات أخرى",
    "الدورات",
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("مقارنة بيانات العائلة"),
        ),
        body: Row(
          children: [
            // القسم الأول: قبل التعديل
            Expanded(
              child: buildScrollableColumn("قبل التعديل", oldFamily),
            ),

            VerticalDivider(width: 1, color: Colors.grey.shade400),

            // القسم الثاني: بعد التعديل
            Expanded(
              child: buildScrollableColumn("بعد التعديل", newFamily, compareWith: oldFamily),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildScrollableColumn(String title, FamilyData data, {FamilyData? compareWith}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.grey.shade300,
          width: double.infinity,
          child: Center(
            child: Text(
              title,
              style: GoogleFonts.tajawal(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  buildInfoCard(
                    title: "تصنيف العائلة ",
                    icon: Icons.info_outline,
                    children: [
                      buildInfoRow(Icons.person, "التصنيف", data.fff),
                      // buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, data.maritalStatus),
                      // buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother, data.motherHealth),
                      // buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, data.motherID),
                      // buildInfoRow(Icons.person, ConstStrings.FatherName, data.fatherName),
                      // buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, data.fatherHealth),
                      // buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, data.fatherID),
                    ],
                  ),

                  const SizedBox(height: 20),
                  // ✅ معلومات العائلة
                  buildInfoCard(
                    title: ConstStrings.FamilyInformation,
                    icon: Icons.family_restroom,
                    children: [
                      buildInfoRow(Icons.person, ConstStrings.MotherName, data.motherName),
                      buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, data.maritalStatus),
                      buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother, data.motherHealth),
                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, data.motherID),
                      buildInfoRow(Icons.person, ConstStrings.FatherName, data.fatherName),
                      buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, data.fatherHealth),
                      buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, data.fatherID),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ✅ معلومات السكن
                  buildInfoCard(
                    title: ConstStrings.HousingInformation,
                    icon: Icons.house,
                    children: [
                      buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, data.address),
                      buildInfoRow(Icons.location_on, ConstStrings.sector, data.sector),
                      buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, data.housingStatus),
                      buildInfoRow(Icons.house_outlined, ConstStrings.NatureHfHousing, data.housingType),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ✅ جدول الأطفال
                  Text(
                    ConstStrings.children,
                    style: GoogleFonts.cairo(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  compareWith == null
                      ? buildDynamicChildrenTable(
                    headers: _buildChildrenHeaders(),
                    data: data.childrenData,
                    rowBuilder: (row) => _buildChildrenRow(row),
                  )
                      : buildComparedChildrenTable(
                    oldData: compareWith.childrenData,
                    newData: data.childrenData,
                    keys: _childrenKeys,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildChildrenHeaders() => _childrenKeys.map((key) {
    return headerCellForChildrenTable(key, _getIconForKey(key));
  }).toList();

  List<Widget> _buildChildrenRow(Map<String, String> row) => _childrenKeys.map((key) {
    return cellForChildrenTable(row[key] ?? "-");
  }).toList();
}
class FamilyData {
  final String fff;

  final String motherName;
  final String motherID;
  final String motherHealth;
  final String fatherName;
  final String fatherID;
  final String fatherHealth;
  final String maritalStatus;
  final String address;
  final String sector;
  final String housingStatus;
  final String housingType;
  final List<Map<String, String>> childrenData;

  FamilyData({
    required this.fff,

    required this.motherName,
    required this.motherID,
    required this.motherHealth,
    required this.fatherName,
    required this.fatherID,
    required this.fatherHealth,
    required this.maritalStatus,
    required this.address,
    required this.sector,
    required this.housingStatus,
    required this.housingType,
    required this.childrenData,
  });
}
Widget buildComparedChildrenTable({
  required List<Map<String, String>> oldData,
  required List<Map<String, String>> newData,
  required List<String> keys,
}) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ✅ الترويسة
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          color: Colors.grey.shade200,
          child: Row(
            children: keys.map((key) {
              IconData icon = _getIconForKey(key); // تابع لاختيار أيقونة حسب الكلمة
              return headerCellForChildrenTable(key, icon);
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),

        // ✅ الصفوف - عدد الصفوف يساوي أكثر عدد بالأطفال
        Column(
          children: List.generate(
            (oldData.length > newData.length ? oldData.length : newData.length),
                (index) {
              final oldRow = index < oldData.length ? oldData[index] : {};
              final newRow = index < newData.length ? newData[index] : {};

              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: keys.map((key) {
                    final oldValue = oldRow[key] ?? "";
                    final newValue = newRow[key] ?? "";
                    final changed = oldValue != newValue;

                    return cellForChildrenTable(
                      newValue.isNotEmpty ? newValue : "-",
                      color: changed ? Colors.orange : Colors.black,
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
IconData _getIconForKey(String key) {
  switch (key) {
    case "الاسم":
    case "اسم الطفل":
      return Icons.person;
    case "العمر":
      return Icons.badge;
    case "الجنس":
      return Icons.person;
    case "الصف":
    case "المرحلة":
      return Icons.school;
    case "نوع الكفالة":
      return Icons.volunteer_activism_outlined;
    case "الملابس":
      return Icons.checkroom;
    case "القرطاسية":
      return Icons.menu_book;
    case "توزيعات أخرى":
      return Icons.volunteer_activism;
    case "الدورات":
      return Icons.cast_for_education;
    default:
      return Icons.info_outline;
  }
}
