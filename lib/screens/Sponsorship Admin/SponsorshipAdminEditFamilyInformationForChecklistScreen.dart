
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../models/GetCheckListByID_model.dart';

// class SponsorshipAdminEditFamilyInformationForChecklistScreen extends StatefulWidget {
//   final Map<String, String> familyData;
//   final List<List<String>> childrenData;
//
//   const SponsorshipAdminEditFamilyInformationForChecklistScreen({
//     super.key,
//     required this.familyData,
//     required this.childrenData,
//   });
//
//   @override
//   State<SponsorshipAdminEditFamilyInformationForChecklistScreen> createState() =>
//       _SponsorshipAdminEditFamilyInformationForChecklistScreenState();
// }

class SponsorshipAdminEditFamilyInformationForChecklistScreen extends StatefulWidget {
  final Map<String, String> familyData;
  final List<List<String>> childrenData;
  final List<Document> documents; // إضافة المستندات

  const SponsorshipAdminEditFamilyInformationForChecklistScreen({
    super.key,
    required this.familyData,
    required this.childrenData,
    required this.documents, // إضافة المستندات
  });

  @override
  State<SponsorshipAdminEditFamilyInformationForChecklistScreen> createState() =>
      _SponsorshipAdminEditFamilyInformationForChecklistScreenState();
}
class _SponsorshipAdminEditFamilyInformationForChecklistScreenState extends State<SponsorshipAdminEditFamilyInformationForChecklistScreen> {
  final Map<String, TextEditingController> controllers = {};
  final List<List<TextEditingController>> childrenControllers = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // // القيم المسموح بها لبعض الحقول كـ Dropdown
  // final dropdownItems = {
  //   ConstStrings.MaritalStatus: ['أرملة', 'متزوجة', 'مطلقة'],
  //   ConstStrings.healthStatuOfMother: ['سليمة', 'ذات إعاقة حركية', 'كبيرة في السن', 'مريضة مرض خطير', 'مريضة مرض بسيط', 'متوفية'],
  //   ConstStrings.healthStatuOfFather: ['بحالة صحية جيدة', 'ذو إعاقة حركية', 'كبير في السن', 'مريض مرض خطير', 'مريض مرض بسيط', 'متوفي'],
  //   ConstStrings.sector: ['1', '2', '3', '4'],
  //   ConstStrings.HousingStatus:  ['جيد', 'وسط', 'سيء'],
  //   ConstStrings.NatureHfHousing:  ['أجرة', 'ملك', 'استضافة'],
  //   ConstStrings.ProviderKinship: ['أب', 'أم', 'أخ', 'أخت', 'عم', 'خالة', 'جد', 'جدة', 'غير ذلك'],
  //   ConstStrings.GuardianKinship: ['أب', 'أم', 'أخ', 'أخت', 'عم', 'خالة', 'جد', 'جدة', 'غير ذلك'],
  //
  // };
  final dropdownItems = {
    ConstStrings.MaritalStatus: ['أرملة', 'متزوجة', 'مطلقة'],
    ConstStrings.healthStatuOfMother: ['سليمة', 'ذات إعاقة حركية', 'كبيرة في السن', 'مريضة مرض خطير', 'مريضة مرض بسيط', 'متوفية'],
    ConstStrings.healthStatuOfFather: ['بحالة صحية جيدة', 'ذو إعاقة حركية', 'كبير في السن', 'مريض مرض خطير', 'مريض مرض بسيط', 'متوفي'],
    ConstStrings.sector: ['1', '2', '3', '4'],
    ConstStrings.HousingStatus:  ['جيد', 'وسط', 'سيء'],
    ConstStrings.NatureHfHousing:  ['أجرة', 'ملك', 'استضافة'],
    ConstStrings.ProviderKinship: [
      'الأب', 'الأم', 'الأخ', 'الأخت', 'الجد', 'الجدة',
      'العم', 'العمة', 'الخال', 'الخالة', 'قريب آخر'
    ],
    ConstStrings.GuardianKinship: [
      'الأب', 'الأم', 'الأخ', 'الأخت', 'الجد', 'الجدة',
      'العم', 'العمة', 'الخال', 'الخالة', 'قريب آخر'
    ],
    // الحقول الجديدة
    'providerHealthStatus': ['سليم', 'ذو إعاقة حركية', 'كبير في السن', 'مريض مرض خطير', 'مريض مرض بسيط', 'متوفي'],
    'guardianHealthStatus': ['سليم', 'ذو إعاقة حركية', 'كبير في السن', 'مريض مرض خطير', 'مريض مرض بسيط', 'متوفي'],
    'motherCauseOfDeath': ['وفاة طبيعية', 'شهيدة'],
    'fatherCauseOfDeath': ['وفاة طبيعية', 'شهيد'],
  };
// أولاً: ضيفي الـ maps خارج الـ class أو بداخله
  final Map<String, String> motherHealthStatusMap = {
    'سليمة': 'سليم',
    'ذات إعاقة حركية': 'ذو إعاقة حركية',
    'كبيرة في السن': 'كبير في السن',
    'مريضة مرض خطير': 'مريض مرض خطير',
    'مريضة مرض بسيط': 'مريض مرض بسيط',
    'متوفية': 'متوفي',
  };

  final Map<String, String> fatherHealthStatusMap = {
    'بحالة صحية جيدة': 'سليم',
    'ذو إعاقة حركية': 'ذو إعاقة حركية',
    'كبير في السن': 'كبير في السن',
    'مريض مرض خطير': 'مريض مرض خطير',
    'مريض مرض بسيط': 'مريض مرض بسيط',
    'متوفي': 'متوفي',
  };

// نضيف متغيرات لتتبع الحالة
  bool _showMotherCauseOfDeath = false;
  bool _showFatherCauseOfDeath = false;
  // // @override
  // // void initState() {
  // //   super.initState();
  // //
  // //   for (String label in [
  // //     ConstStrings.MotherName,
  // //     ConstStrings.MaritalStatus,
  // //     ConstStrings.healthStatuOfMother,
  // //     ConstStrings.NationalIDforMother,
  // //     ConstStrings.FatherName,
  // //     ConstStrings.healthStatuOfFather,
  // //     ConstStrings.NationalIDforFather,
  // //     ConstStrings.Provider,
  // //     ConstStrings.ProviderKinship,
  // //     ConstStrings.Guardian,
  // //     ConstStrings.GuardianKinship,
  // //     ConstStrings.landlinePhoneNumber,
  // //     ConstStrings.mobileNumberOfGuardian,
  // //     ConstStrings.PlaceOfResidence,
  // //     ConstStrings.sector,
  // //     ConstStrings.HousingStatus,
  // //     ConstStrings.NatureHfHousing,
  // //   ]) {
  // //     controllers[label] = TextEditingController(text: widget.familyData[label] ?? "");
  // //   }
  // //
  // //   for (var child in widget.childrenData) {
  // //     final childControllers = List.generate(child.length, (index) => TextEditingController(text: child[index]));
  // //     childrenControllers.add(childControllers);
  // //   }
  // //
  // //   if (childrenControllers.isEmpty) {
  // //     childrenControllers.add(List.generate(9, (_) => TextEditingController()));
  // //   }
  // // }
  // @override
  // void initState() {
  //   super.initState();
  //
  //   // إضافة الحقول الجديدة
  //   for (String label in [
  //     ConstStrings.MotherName,
  //     ConstStrings.MaritalStatus,
  //     ConstStrings.healthStatuOfMother,
  //     ConstStrings.NationalIDforMother,
  //     ConstStrings.FatherName,
  //     ConstStrings.healthStatuOfFather,
  //     ConstStrings.NationalIDforFather,
  //     ConstStrings.Provider,
  //     ConstStrings.ProviderKinship,
  //     ConstStrings.Guardian,
  //     ConstStrings.GuardianKinship,
  //     ConstStrings.landlinePhoneNumber,
  //     ConstStrings.mobileNumberOfGuardian,
  //     ConstStrings.PlaceOfResidence,
  //     ConstStrings.sector,
  //     ConstStrings.HousingStatus,
  //     ConstStrings.NatureHfHousing,
  //   ]) {
  //     controllers[label] = TextEditingController(text: widget.familyData[label] ?? "");
  //   }
  //
  //   // تعديل بيانات الأطفال لتشمل جميع الحقول
  //   for (var child in widget.childrenData) {
  //     final childControllers = List.generate(child.length, (index) => TextEditingController(text: child[index]));
  //     childrenControllers.add(childControllers);
  //   }
  //
  //   if (childrenControllers.isEmpty) {
  //     childrenControllers.add(List.generate(7, (_) => TextEditingController()));
  //   }
  // }
  @override
  void initState() {
    super.initState();

    // إضافة الحقول الجديدة
    for (String label in [
      ConstStrings.MotherName,
      ConstStrings.MaritalStatus,
      ConstStrings.healthStatuOfMother,
      ConstStrings.NationalIDforMother,
      ConstStrings.FatherName,
      ConstStrings.healthStatuOfFather,
      ConstStrings.NationalIDforFather,
      ConstStrings.Provider,
      ConstStrings.ProviderKinship,
      ConstStrings.Guardian,
      ConstStrings.GuardianKinship,
      ConstStrings.landlinePhoneNumber,
      ConstStrings.mobileNumberOfGuardian,
      ConstStrings.PlaceOfResidence,
      ConstStrings.sector,
      ConstStrings.HousingStatus,
      ConstStrings.NatureHfHousing,
      // الحقول الجديدة
      'numberOfChildren', // عدد الأطفال
      'familyBookNumber', // رقم دفتر العائلة
      'providerHealthStatus', // الحالة الصحية للمعيل
      'guardianHealthStatus', // الحالة الصحية للوصي
      'motherCauseOfDeath', // سبب وفاة الأم
      'fatherCauseOfDeath', // سبب وفاة الأب
    ]) {
      controllers[label] = TextEditingController(text: widget.familyData[label] ?? "");
    }

    // تعديل بيانات الأطفال لتشمل جميع الحقول
    for (var child in widget.childrenData) {
      final childControllers = List.generate(child.length, (index) => TextEditingController(text: child[index]));
      childrenControllers.add(childControllers);
    }

    if (childrenControllers.isEmpty) {
      childrenControllers.add(List.generate(7, (_) => TextEditingController()));
    }
    _showMotherCauseOfDeath = controllers[ConstStrings.healthStatuOfMother]?.text == 'متوفية';
    _showFatherCauseOfDeath = controllers[ConstStrings.healthStatuOfFather]?.text == 'متوفي';
  }

  Widget formField(String label, IconData? prefixIcon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        TextFormField(
          controller: controllers[label],
          validator: (value) => (value == null || value.trim().isEmpty) ? 'هذا الحقل مطلوب' : null,
          decoration: InputDecoration(
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
            labelText: label,
            labelStyle: GoogleFonts.cairo(fontSize: 13),
            filled: true,
            fillColor: ConstColors.darkWhite,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ⭐ دالة جديدة لحقول Dropdown
  // Widget formDropdownField(String label, IconData? prefixIcon, List<String> items) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const SizedBox(height: 4),
  //       DropdownButtonFormField<String>(
  //         value: controllers[label]!.text.isEmpty ? null : controllers[label]!.text,
  //         onChanged: (value) {
  //           setState(() {
  //             controllers[label]!.text = value!;
  //           });
  //         },
  //         validator: (value) => (value == null || value.trim().isEmpty) ? 'هذا الحقل مطلوب' : null,
  //         decoration: InputDecoration(
  //           prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
  //           labelText: label,
  //           labelStyle: GoogleFonts.cairo(fontSize: 13),
  //           filled: true,
  //           fillColor: ConstColors.darkWhite,
  //           enabledBorder: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8),
  //             borderSide: BorderSide(color: Colors.grey.shade400),
  //           ),
  //           focusedBorder: OutlineInputBorder(
  //             borderRadius: BorderRadius.circular(8),
  //             borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
  //           ),
  //         ),
  //         items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
  //       ),
  //     ],
  //   );
  // }
  // ثانياً: عدلي على الدالة formDropdownField
  Widget formDropdownField(String label, IconData? prefixIcon, List<String> items) {
    String currentValue = controllers[label]!.text;

    // عمل mapping للقيمة الحالية حسب نوع الحقل
    if (label == ConstStrings.healthStatuOfMother) {
      currentValue = motherHealthStatusMap.entries
          .firstWhere((entry) => entry.value == currentValue,
          orElse: () => MapEntry('', currentValue))
          .key;
    }
    else if (label == ConstStrings.healthStatuOfFather) {
      currentValue = fatherHealthStatusMap.entries
          .firstWhere((entry) => entry.value == currentValue,
          orElse: () => MapEntry('', currentValue))
          .key;
    }

    // التأكد من أن القيمة الحالية موجودة في القائمة
    bool valueExists = items.contains(currentValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: valueExists ? currentValue : null,
          // onChanged: (value) {
          //   setState(() {
          //     // عمل mapping عكسي عند التحديد
          //     if (label == ConstStrings.healthStatuOfMother) {
          //       controllers[label]!.text = motherHealthStatusMap[value] ?? value!;
          //     }
          //     else if (label == ConstStrings.healthStatuOfFather) {
          //       controllers[label]!.text = fatherHealthStatusMap[value] ?? value!;
          //     }
          //     else {
          //       controllers[label]!.text = value!;
          //     }
          //   });
          // },
          onChanged: (value) {
            setState(() {
              // عمل mapping عكسي عند التحديد
              if (label == ConstStrings.healthStatuOfMother) {
                controllers[label]!.text = motherHealthStatusMap[value] ?? value!;
                _showMotherCauseOfDeath = value == 'متوفية';
              }
              else if (label == ConstStrings.healthStatuOfFather) {
                controllers[label]!.text = fatherHealthStatusMap[value] ?? value!;
                _showFatherCauseOfDeath = value == 'متوفي';
              }
              else {
                controllers[label]!.text = value!;
              }
            });
          },
          validator: (value) => (value == null || value.trim().isEmpty) ? 'هذا الحقل مطلوب' : null,
          decoration: InputDecoration(
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
            labelText: label,
            labelStyle: GoogleFonts.cairo(fontSize: 13),
            filled: true,
            fillColor: ConstColors.darkWhite,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade400),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade600, width: 1.5),
            ),
          ),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        ),
      ],
    );
  }
  Widget buildField(String label, IconData? icon) {
    if (dropdownItems.containsKey(label)) {
      return formDropdownField(label, icon, dropdownItems[label]!);
    }
    return formField(label, icon);
  }
  Widget formRowDouble(BuildContext context, String label1, IconData? prefixIcon1, String label2, IconData? prefixIcon2) {


    return Row(
      children: [
        Expanded(child: buildField(label1, prefixIcon1)),
        const SizedBox(width: 16),
        if (label2.isNotEmpty) Expanded(child: buildField(label2, prefixIcon2)),
      ],
    );
  }

  // ⭐ دالة جديدة لتحويل خانات الأطفال إلى Dropdown حسب الحاجة
  Widget editableCell(TextEditingController controller, {List<String>? dropdownItems}) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: dropdownItems == null
          ? TextFormField(
        controller: controller,
        validator: (value) => (value == null || value.trim().isEmpty) ? 'مطلوب' : null,
        decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
      )
          : DropdownButtonFormField<String>(
        value: controller.text.isEmpty ? null : controller.text,
        onChanged: (value) {
          setState(() {
            controller.text = value!;
          });
        },
        validator: (value) => (value == null || value.trim().isEmpty) ? 'مطلوب' : null,
        decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
        items: dropdownItems.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text("تعديل معلومات العائلة")),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // ... نفس تصميم الكروت مع استخدام formRowDouble المعدّلة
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
                              // buildInfoCard(
                              //   title: ConstStrings.FamilyInformation,
                              //   icon: Icons.family_restroom,
                              //   children:[
                              //     formRowDouble(context, ConstStrings.MotherName,Icons.person,
                              //         ConstStrings.MaritalStatus,Icons.family_restroom),
                              //     SizedBox(
                              //       height: 5,
                              //     ),
                              //     formRowDouble(context,
                              //         ConstStrings.healthStatuOfMother,Icons.heart_broken_outlined,
                              //         ConstStrings.NationalIDforMother,Icons.numbers),
                              //     SizedBox(
                              //       height: 5,
                              //     ),
                              //     formRowDouble(context, ConstStrings.FatherName,Icons.person,
                              //         ConstStrings.healthStatuOfFather,Icons.heart_broken_outlined),
                              //     SizedBox(
                              //       height: 5,
                              //     ),
                              //     SizedBox(
                              //       width: 360,
                              //       child: formRowDouble(
                              //           context, ConstStrings.NationalIDforFather,Icons.numbers,
                              //           "",null),
                              //     ),
                              //
                              //   ],
                              // ),
                              buildInfoCard(
                                title: ConstStrings.FamilyInformation,
                                icon: Icons.family_restroom,
                                children:[
                                  // الحقول الجديدة في البداية
                                  formRowDouble(context, 'عدد الأطفال', Icons.child_care, 'رقم دفتر العائلة', Icons.numbers),
                                  const Divider(),

                                  // الحقول الحالية
                                  formRowDouble(context, ConstStrings.MotherName,Icons.person,
                                      ConstStrings.MaritalStatus,Icons.family_restroom),
                                  SizedBox(height: 5),

                                  // حقل الحالة الصحية للأم مع سبب الوفاة إذا كانت متوفية
                                  formRowDouble(context,
                                      ConstStrings.healthStatuOfMother,Icons.heart_broken_outlined,
                                      ConstStrings.NationalIDforMother,Icons.numbers),
                                  SizedBox(height: 5),

                                  // إذا كانت الأم متوفية، نضيف حقل سبب الوفاة
                                  if (controllers[ConstStrings.healthStatuOfMother]?.text == 'متوفية')
                                    formRowDouble(context, 'سبب وفاة الأم', Icons.heart_broken, '', null),

                                  formRowDouble(context, ConstStrings.FatherName,Icons.person,
                                      ConstStrings.healthStatuOfFather,Icons.heart_broken_outlined),
                                  SizedBox(height: 5),

                                  // إذا كان الأب متوفي، نضيف حقل سبب الوفاة
                                  if (controllers[ConstStrings.healthStatuOfFather]?.text == 'متوفي')
                                    formRowDouble(context, 'سبب وفاة الأب', Icons.heart_broken, '', null),

                                  SizedBox(
                                    width: 360,
                                    child: formRowDouble(
                                        context, ConstStrings.NationalIDforFather,Icons.numbers,
                                        "",null),
                                  ),
                                ],
                              ),
                              // buildInfoCard(
                              //   title: ConstStrings.ProviderAndGuardianInformation,
                              //   icon: Icons.people_outline,
                              //   children:[
                              //
                              //     formRowDouble(
                              //         context, ConstStrings.Provider,Icons.person,
                              //         ConstStrings.ProviderKinship,Icons.people_alt_outlined),
                              //     SizedBox(
                              //       height: 5,
                              //     ),
                              //     formRowDouble(
                              //         context, ConstStrings.Guardian,Icons.person,
                              //         ConstStrings.GuardianKinship,Icons.people_alt_outlined),
                              //   ],
                              // ),
                              buildInfoCard(
                                title: ConstStrings.ContactInformation,
                                icon: Icons.phone,
                                children:[
                                  formRowDouble(context,
                                      ConstStrings.landlinePhoneNumber,Icons.phone,
                                      ConstStrings.mobileNumberOfGuardian,Icons.phone),

                                  SizedBox(height: 60,),

                                ],
                              ),

                            ],
                          ),
                        ),
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Column(
                            children: [
                              buildInfoCard(
                                title: ConstStrings.ProviderAndGuardianInformation,
                                icon: Icons.people_outline,
                                children:[
                                  formRowDouble(
                                      context, ConstStrings.Provider,Icons.person,
                                      ConstStrings.ProviderKinship,Icons.people_alt_outlined),
                                  SizedBox(height: 5),

                                  // الحقل الجديد: الحالة الصحية للمعيل
                                  formRowDouble(context, 'الحالة الصحية للمعيل', Icons.health_and_safety,
                                      'الرقم الوطني للمعيل', Icons.numbers),
                                  SizedBox(height: 5),

                                  formRowDouble(
                                      context, ConstStrings.Guardian,Icons.person,
                                      ConstStrings.GuardianKinship,Icons.people_alt_outlined),
                                  SizedBox(height: 5),

                                  // الحقل الجديد: الحالة الصحية للوصي
                                  formRowDouble(context, 'الحالة الصحية للوصي', Icons.health_and_safety,
                                      'الرقم الوطني للوصي', Icons.numbers),
                                ],
                              ),
                              buildInfoCard(
                                title: ConstStrings.HousingInformation,
                                icon: Icons.house,
                                children: [

                                  formRowDouble(context, ConstStrings.PlaceOfResidence,Icons.location_on,
                                      ConstStrings.sector,Icons.location_on),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(context, ConstStrings.HousingStatus,Icons.house_outlined,
                                      ConstStrings.NatureHfHousing,Icons.house_outlined),
                                  SizedBox(height: 110,),

                                ],

                              ),

                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    const SizedBox(height: 30),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        ConstStrings.children,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: ConstColors.darkBlue,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // buildDynamicChildrenTable(
                    //   headers: [
                    //     headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                    //     headerCellForChildrenTable(ConstStrings.Gender, Icons.person),
                    //     headerCellForChildrenTable(ConstStrings.age, Icons.badge),
                    //     headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                    //   ],
                    //   data: List.generate(childrenControllers.length, (index) => {'index': index.toString()}),
                    //   rowBuilder: (child) {
                    //     final index = int.parse(child['index']!);
                    //     return List.generate(childrenControllers[index].length, (i) {
                    //       final controller = childrenControllers[index][i];
                    //
                    //         return editableCell(controller);
                    //
                    //     });
                    //   },
                    // ),
                    buildDynamicChildrenTable(
                      headers: [
                        headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                        headerCellForChildrenTable('تاريخ الميلاد', Icons.date_range_outlined),
                        headerCellForChildrenTable(ConstStrings.age, Icons.badge),
                        headerCellForChildrenTable('الحالة الدراسية', Icons.school),
                        headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                        // headerCellForChildrenTable('حالة الموافقة', Icons.person),
                        // headerCellForChildrenTable('سبب الرفض', Icons.cancel),
                      ],
                      data: List.generate(childrenControllers.length, (index) => {'index': index.toString()}),
                      rowBuilder: (child) {
                        final index = int.parse(child['index']!);
                        return [
                          editableCell(childrenControllers[index][0]), // الاسم
                          editableCell(childrenControllers[index][1]), // تاريخ الميلاد
                          editableCell(childrenControllers[index][2]), // العمر
                          editableCell(childrenControllers[index][3]), // الحالة الدراسية
                          editableCell(childrenControllers[index][4]), // الصف
                          // editableCell(childrenControllers[index][5]), // حالة الموافقة
                          // editableCell(childrenControllers[index][6]), // سبب الرفض
                        ];
                      },
                    ),
                    // في الـ build method، بعد جدول الأطفال
                    const SizedBox(height: 20),
                    buildInfoCard(
                      title: "المستندات المرفقة",
                      icon: Icons.attach_file,
                      children: widget.documents.map((document) =>
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final url = Uri.parse(document.filePath);
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                              icon: const Icon(Icons.attach_file),
                              label: Text(document.title),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: ConstColors.orange,
                                backgroundColor: ConstColors.gray,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                      ).toList(),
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
                    builder: (_) => Directionality(
                      textDirection: TextDirection.rtl,

                      child: AlertDialog(
                        title: Text("تأكيد الحفظ"),
                        content: Text("هل أنت متأكد من حفظ التعديلات؟"),
                        actions: [
                          Row(
                            children: [

                              TextButton(onPressed: () => Navigator.pop(context), child: Text("إلغاء")),
                              SizedBox(width: 30,),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  validateAndSave();
                                },
                                child: Text("تأكيد",
                                  style: TextStyle(color: Colors.white),),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ConstColors.orange, // ✅ لون برتقالي
                                ),
                              ),],
                          ),


                        ],
                      ),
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

  void validateAndSave() {
    if (_formKey.currentState!.validate()) {
      saveData();
      showTopLeftSnackbar(context, "تم حفظ التعديلات بنجاح");
    } else {
      showTopLeftSnackbar(context, "يرجى تعبئة جميع الحقول المطلوبة", isError: true);
    }
  }

  void saveData() {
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
  // // في الـ cubit أو repository الخاص بك
  // Future<void> updateCheckList({
  //   required String sessionId,
  //   required Map<String, dynamic> familyData,
  //   required List<Map<String, dynamic>> childrenData,
  //   required List<MultipartFile> documents,
  // }) async {
  //   var request = http.MultipartRequest(
  //     'POST',
  //     Uri.parse('https://123.0.1.0000/opc/UpdateCheckList/SC'),
  //   );
  //
  //   // إضافة headers
  //   request.headers['Authorization'] = 'Bearer YOUR_TOKEN_HERE';
  //
  //   // إضافة حقول العائلة
  //   familyData.forEach((key, value) {
  //     if (value != null) {
  //       request.fields[key] = value.toString();
  //     }
  //   });
  //
  //   // إضافة حقول الأطفال
  //   for (int i = 0; i < childrenData.length; i++) {
  //     childrenData[i].forEach((key, value) {
  //       if (value != null) {
  //         request.fields['children[$i][$key]'] = value.toString();
  //       }
  //     });
  //   }
  //
  //   // إضافة المستندات
  //   for (var document in documents) {
  //     request.files.add(document);
  //   }
  //
  //   var response = await request.send();
  //   if (response.statusCode == 200) {
  //     print('تم التحديث بنجاح');
  //   } else {
  //     print('فشل التحديث: ${response.statusCode}');
  //   }
  // }
}

