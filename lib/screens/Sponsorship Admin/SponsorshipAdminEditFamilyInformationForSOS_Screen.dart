
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminEditFamilyInformationForSOS_Screen extends StatefulWidget {
  final Map<String, String> familyData;
  final List<List<String>> childrenData;
  final List<List<String>> DistributionData;


  const SponsorshipAdminEditFamilyInformationForSOS_Screen({
    super.key,
    required this.familyData,
    required this.childrenData,
    required this.DistributionData,

  });

  @override
  State<SponsorshipAdminEditFamilyInformationForSOS_Screen> createState() =>
      _SponsorshipAdminEditFamilyInformationForSOS_ScreenState();
}


class _SponsorshipAdminEditFamilyInformationForSOS_ScreenState extends State<SponsorshipAdminEditFamilyInformationForSOS_Screen> {
  final Map<String, TextEditingController> controllers = {};
  final List<List<TextEditingController>> childrenControllers = [];
  final List<List<TextEditingController>> DistributionControllers = [];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // القيم المسموح بها لبعض الحقول كـ Dropdown
  final dropdownItems = {
    ConstStrings.MaritalStatus: ['أرملة', 'متزوجة', 'مطلقة'],
    ConstStrings.healthStatuOfMother: ['جيدة', 'مريضة', 'متوفاة'],
    ConstStrings.healthStatuOfFather: ['جيدة', 'مريض', 'متوفى'],
    ConstStrings.sector: ['1', '2', '3', '4'],
    ConstStrings.HousingStatus:  ['جيدة', 'متوسطة', 'سيئة'],
    ConstStrings.NatureHfHousing:  ['إيجار', 'ملك', 'مشترك'],
    ConstStrings.ProviderKinship: ['أب', 'أم', 'أخ', 'أخت', 'عم', 'خالة', 'جد', 'جدة', 'غير ذلك'],
    ConstStrings.GuardianKinship: ['أب', 'أم', 'أخ', 'أخت', 'عم', 'خالة', 'جد', 'جدة', 'غير ذلك'],

  };
  final genderItems = ['ذكر', 'أنثى'];

  final sponsorshipItems = ['خارجية', 'داخلية'];


  @override
  void initState() {
    super.initState();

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
    ]) {
      controllers[label] = TextEditingController(text: widget.familyData[label] ?? "");
    }

    for (var child in widget.childrenData) {
      final childControllers = List.generate(child.length, (index) => TextEditingController(text: child[index]));
      childrenControllers.add(childControllers);
    }

    if (childrenControllers.isEmpty) {
      childrenControllers.add(List.generate(9, (_) => TextEditingController()));
    }
    for (var Distribution in widget.DistributionData) {
      final distributionControllers = List.generate(Distribution.length, (index) => TextEditingController(text: Distribution[index]));
      DistributionControllers.add(distributionControllers);
    }

    if (DistributionControllers.isEmpty) {
      DistributionControllers.add(List.generate(9, (_) => TextEditingController()));
    }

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
  Widget formDropdownField(String label, IconData? prefixIcon, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: controllers[label]!.text.isEmpty ? null : controllers[label]!.text,
          onChanged: (value) {
            setState(() {
              controllers[label]!.text = value!;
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
  Widget editableNotsCell(TextEditingController controller, {List<String>? dropdownItems}) {
    return Container(
      width: 500,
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
                              buildInfoCard(
                                title: ConstStrings.FamilyInformation,
                                icon: Icons.family_restroom,
                                children: [
                                  formRowDouble(context, ConstStrings.MotherName,Icons.person,
                                      ConstStrings.MaritalStatus,Icons.family_restroom),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(context,
                                      ConstStrings.healthStatuOfMother,Icons.heart_broken_outlined,
                                      ConstStrings.NationalIDforMother,Icons.numbers),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(context, ConstStrings.FatherName,Icons.person,
                                      ConstStrings.healthStatuOfFather,Icons.heart_broken_outlined),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  SizedBox(
                                    width: 360,
                                    child: formRowDouble(
                                        context, ConstStrings.NationalIDforFather,Icons.numbers,
                                        "",null),
                                  ),

                                ],
                              ),
                              buildInfoCard(
                                title: ConstStrings.ProviderAndGuardianInformation,
                                icon: Icons.people_outline,
                                children: [

                                  formRowDouble(
                                      context, ConstStrings.Provider,Icons.person,
                                      ConstStrings.ProviderKinship,Icons.people_alt_outlined),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(
                                      context, ConstStrings.Guardian,Icons.person,
                                      ConstStrings.GuardianKinship,Icons.people_alt_outlined),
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
                              buildInfoCard(
                                title: ConstStrings.ContactInformation,
                                icon: Icons.phone,
                                children: [
                                  formRowDouble(context,
                                      ConstStrings.landlinePhoneNumber,Icons.phone,
                                      ConstStrings.mobileNumberOfGuardian,Icons.phone),

                                  SizedBox(height: 60,),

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

                    buildDynamicChildrenTable(
                      headers: [
                        headerCellForChildrenTable(ConstStrings.childName, Icons.person),
                        headerCellForChildrenTable(ConstStrings.Gender, Icons.person),
                        headerCellForChildrenTable(ConstStrings.age, Icons.badge),
                        headerCellForChildrenTable(ConstStrings.classroom, Icons.school),
                        headerCellForChildrenTable(ConstStrings.Type_of_sponsorship, Icons.volunteer_activism_outlined),
                      ],
                      data: List.generate(childrenControllers.length, (index) => {'index': index.toString()}),
                      rowBuilder: (child) {
                        final index = int.parse(child['index']!);
                        return List.generate(childrenControllers[index].length, (i) {
                          final controller = childrenControllers[index][i];
                          if (i == 1) {
                            return editableCell(controller, dropdownItems: genderItems);
                          } else if (i == 4) {
                            return editableCell(controller, dropdownItems: sponsorshipItems);
                          } else {
                            return editableCell(controller);
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 30),

                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(ConstStrings.providedDistributions, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                          color: ConstColors.darkBlue)),
                    ),
                    const SizedBox(height: 12),

                    buildDynamicChildrenTable(
                      headers: [

                        headerCellForChildrenTable(ConstStrings.DistributionName, Icons.volunteer_activism_sharp),
                        headerCellForChildrenTable(ConstStrings.amount, Icons.attach_money),
                        Container(
                          width: 500,

                          child: Center(
                            child: Row(
                              children: [
                                Icon(Icons.note_alt_outlined, size: 16,
                                  color: ConstColors.orange,),
                                SizedBox(width: 4),
                                Text(ConstStrings.Notes, style: TextStyle(fontWeight: FontWeight.bold,
                                    color: ConstColors.darkBlue)),
                              ],
                            ),
                          ),
                        ),
                      ],
                      data: List.generate(DistributionControllers.length, (index) => {'index': index.toString()}),
                      rowBuilder: (child) {
                        final index = int.parse(child['index']!);
                        return List.generate(DistributionControllers[index].length, (i) {
                          final controller = DistributionControllers[index][i];
                          if (i == 2) {
                            return editableNotsCell(controller);
                          }  else {
                            return editableCell(controller);
                          }

                        });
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
}

