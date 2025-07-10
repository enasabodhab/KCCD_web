
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminEditChildInformationScreen extends StatefulWidget {
  final Map<String, String> familyData;

  const SponsorshipAdminEditChildInformationScreen({
    super.key,
    required this.familyData,
  });

  @override
  State<SponsorshipAdminEditChildInformationScreen> createState() =>
      _SponsorshipAdminEditChildInformationScreenState();
}


class _SponsorshipAdminEditChildInformationScreenState extends State<SponsorshipAdminEditChildInformationScreen> {
  final Map<String, TextEditingController> controllers = {};
  // final List<List<TextEditingController>> childrenControllers = [];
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
  ConstStrings.Gender: ['ذكر', 'أنثى'],
  ConstStrings.Type_of_sponsorship: ['خارجية', 'داخلية'],

  };



  @override
  void initState() {
    super.initState();

    for (String label in [
      ConstStrings.childName,
      ConstStrings.age,
      ConstStrings.Gender,
      ConstStrings.classroom,
      ConstStrings.Type_of_sponsorship,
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
      ConstStrings.ClothingAndShoes,
      ConstStrings.Stationery,
      ConstStrings.TrainingCourses,
      ConstStrings.OtherDistributions,
    ]) {
      controllers[label] = TextEditingController(text: widget.familyData[label] ?? "");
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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text("تعديل معلومات الطفل")),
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
                                title: ConstStrings.ChildInformation,
                                icon: Icons.perm_identity,
                                children: [

                                  formRowDouble(
                                      context, ConstStrings.childName,Icons.person,
                                      ConstStrings.age,Icons.badge),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(
                                      context, ConstStrings.Gender,Icons.person,
                                      ConstStrings.classroom,Icons.school),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  SizedBox(
                                    width: 360,
                                    child: formRowDouble(
                                        context,  ConstStrings.Type_of_sponsorship,Icons.volunteer_activism_outlined,
                                        "",null),
                                  ),

                                ],
                              ),
                              buildInfoCard(
                                title: ConstStrings.FamilyInformation,
                                icon: Icons.family_restroom,
                                children:[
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
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Column(
                            children: [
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
                              buildInfoCard(
                                title: ConstStrings.HousingInformation,
                                icon: Icons.house,
                                children:  [

                                  formRowDouble(context, ConstStrings.PlaceOfResidence,Icons.location_on,
                                      ConstStrings.sector,Icons.location_on),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(context, ConstStrings.HousingStatus,Icons.house_outlined,
                                      ConstStrings.NatureHfHousing,Icons.house_outlined),
                                  SizedBox(height: 90,),

                                ],

                              ),
                              buildInfoCard(
                                title: ConstStrings.providedDistributions,
                                icon: Icons.volunteer_activism_outlined,
                                children: [

                                  formRowDouble(context, ConstStrings.ClothingAndShoes,Icons.checkroom,
                                      ConstStrings.Stationery,Icons.menu_book),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  formRowDouble(context, ConstStrings.TrainingCourses,Icons.cast_for_education,
                                      ConstStrings.OtherDistributions,Icons.volunteer_activism),
                                  SizedBox(height: 90,),

                                ],

                              ),

                            ],
                          ),
                        ),
                      ],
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



  }

  @override
  void dispose() {
    for (var c in controllers.values) {
      c.dispose();
    }

    super.dispose();
  }
}

