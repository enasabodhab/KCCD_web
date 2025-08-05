import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../bloc/SponsorshipRequests/GetAllFamiliesCubit.dart';
import '../../bloc/SponsorshipRequests/GetAllFamiliesStates.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'SponsorshipAdminGuaranteeRequestsFamilyInformationScreen.dart';


class SponsorshipAdminGuaranteeRequestsScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminGuaranteeRequestsScreen> createState() => _SponsorshipAdminGuaranteeRequestsScreenState();
}

class _SponsorshipAdminGuaranteeRequestsScreenState extends State<SponsorshipAdminGuaranteeRequestsScreen> {
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (_) => GetAllFamiliesCubit()..getAllFamilies(classification: "طلب كفالة"),
      child: Builder(
        builder: (context) {
          final screenWidth = MediaQuery.of(context).size.width;
          int crossAxisCount = 2;
          if (screenWidth >= 1200) {
            crossAxisCount = 4;
          } else if (screenWidth >= 800) {
            crossAxisCount = 3;
          }
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                screenWidth >= 800
                 ?Row(
                  children: [
                    Expanded(
                      child: buildSearchField(
                        controller: searchController,
                        onChanged: (value) {
                        },
                      ),
                    ),
                    SizedBox(width: 20),
                    ElevatedButton.icon(

                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                        backgroundColor: ConstColors.orange,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      ),
                      onPressed: (){},
                      icon:  Icon(Icons.upload_sharp, color: Colors.white),
                      label:  Center(child: Text(ConstStrings.RaisedForExamination, style: TextStyle(color:Colors.white,
                          fontWeight: FontWeight.bold))),
                    ),

                    SizedBox(width: 20),
                    ElevatedButton.icon(

                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

                        backgroundColor: ConstColors.darkBlue,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      ),
                      onPressed: (){
                        // motherDialog();
                        showFamilyInformationWizard(context);
                      },
                      icon:  Icon(Icons.add, color: Colors.white),
                      label:  Center(child: Text(ConstStrings.AddRequest, style: TextStyle(color:Colors.white,
                          fontWeight: FontWeight.bold))),
                    ),
                  ],
                )

              : Row(
                  children: [
                    Expanded(
                      child: buildSearchField(
                        controller: searchController,
                        onChanged: (value) {
                        },
                      ),
                    ),
                    SizedBox(width: 20),
                    Tooltip(
                      message: ConstStrings.RaisedForExamination,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ConstColors.orange,
                          padding: EdgeInsets.symmetric(horizontal:  12 , vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.upload_sharp, color: Colors.white),
                        label: Text('')

                      ),
                    ),
                    SizedBox(width: 20),
                    Tooltip(
                      message:ConstStrings.AddRequest,
                      child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ConstColors.darkBlue,
                            padding: EdgeInsets.symmetric(horizontal:  10 , vertical: 20),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: () {
                            showFamilyInformationWizard(context);
                          },
                          icon: const Icon(Icons.add, color: Colors.white),
                          label: Text('')

                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),


                ListOfFamilies(),
              ],
            ),
          );
        }
      ),
    );


  }

  Widget ListOfFamilies() {
    return Expanded(
      child: BlocBuilder<GetAllFamiliesCubit, GetAllFamiliesStates>(
        builder: (context, state) {
          if (state is GetAllFamiliesLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetAllFamiliesErrorState) {
            return Center(child: Text('خطأ: ${state.error}'));
          }

          final families = GetAllFamiliesCubit.get(context).familiesList;

          if (families.isEmpty) {
            return const Center(child: Text('لا يوجد عائلات حاليًا'));
          }

          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 300,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.2,
              mainAxisExtent: 200,
            ),
            itemCount: families.length,
            itemBuilder: (context, index) {
              final family = families[index];
              return Stack(
                children: [
                  buildCardWithOutIcon(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// ✅ اسم المعيل
                          labeledText(ConstStrings.Provider, family.trusteeName ?? 'غير معروف'),

                          const SizedBox(height: 10),

                          /// ✅ عدد الأطفال
                          labeledText(ConstStrings.NumberOfChildren, family.numberOfChildren?.toString() ?? '0'),

                          const SizedBox(height: 10),

                          /// ✅ رقم الهاتف
                          labeledText(ConstStrings.ContactInformation, family.trusteePhoneNumber ?? 'غير معروف'),
                        ],
                      ),
                    ),
                  )
                      .animate()
                      .fade(delay: (100 * index).ms, duration: 300.ms)
                      .scale(begin: const Offset(0.95, 0.95)),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: TextButton(
                      onPressed: () {
                        Navigat_To(context, SponsorshipAdminGuaranteeRequestsFamilyInformationScreen(familyId: 1));
                      },
                      child: const Text(ConstStrings.Details),
                    ),
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }


  void showFamilyInformationWizard(BuildContext context) {
    int currentStep = 0;

    String selectedAnswerForMotherGuardian = '';
    String selectedAnswerForMotherProvider = '';
    String selectedAnswerForFatherGuardian = '';
    String selectedAnswerForFatherProvider = '';
    bool showGuardianStep = true;
    bool showProviderStep = true;

    final formKey = GlobalKey<FormState>();

    // Controllers
    final TextEditingController nameController = TextEditingController();
    final TextEditingController FatherNameController = TextEditingController();
    final TextEditingController nationalIDforMotherController = TextEditingController();
    final TextEditingController nationalIDforFatherController = TextEditingController();
    final TextEditingController NameOfProviderController = TextEditingController();
    final TextEditingController NameOfGuardianController = TextEditingController();
    final TextEditingController homePlaceController = TextEditingController();
    final TextEditingController mobileNumberController = TextEditingController();
    final TextEditingController landlinePhoneNumberController = TextEditingController();

    String? selectedMaritalStatus;
    String? selectedHealthStatuOfMother;
    String? selectedHealthStatuOfFather;
    String? selectedRelationshipOfProvider;
    String? selectedRelationshipOfGuardian;
    String? selectedNumberOfChildren;
    String? selectedHousingStatus;
    String? selectedNatureHfHousing;

    final List<String> titles = [
      ConstStrings.EnterInformationOfMother,
      ConstStrings.EnterInformationOfFather,
      ConstStrings.EnterInformationOfProvider,
      ConstStrings.EnterInformationOfGuardian,
      ConstStrings.EnterInformationOfFamily,
    ];
    final screenWidth = MediaQuery.of(context).size.width;

    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: StatefulBuilder(
            builder: (context, setStateDialog) {
              final List<Widget> steps = [

                // ✅ Step 0 - الأم
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Text(
                      "يرجى إدخال معلومات الأم .",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 30),
                    inputFormFieldWithIcon(
                      label: ConstStrings.MotherName,
                      controller: nameController,
                      icon: Icons.person,
                      hint: "أدخل اسم الأم",
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.MaritalStatus,
                      options: ["متزوجة", "مطلقة", "أرملة"],
                      selectedValue: selectedMaritalStatus,
                      onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
                        return null;
                      },
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.healthStatuOfMother,
                      options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
                      selectedValue: selectedHealthStatuOfMother,
                      onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                        return null;
                      },
                    ),
                    inputFormFieldWithIcon(
                      label:ConstStrings.NationalIDforMother,
                      controller: nationalIDforMotherController,
                      icon: Icons.numbers,
                      hint: "أدخل الرقم الوطني",
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
                    ),
                    yesNoSelectorFormField(
                      label: ConstStrings.IsMotherGuardian + "؟",
                      selectedValue: selectedAnswerForMotherGuardian,
                      onChanged: (val) {
                        setStateDialog(() {
                          selectedAnswerForMotherGuardian = val;
                          showGuardianStep = val != "نعم";
                        });
                      },
                      validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                    ),
                    yesNoSelectorFormField(
                      label:  ConstStrings.IsMotherProvider + "؟",
                      selectedValue: selectedAnswerForMotherProvider,
                      onChanged: (val) {
                        setStateDialog(() {
                          selectedAnswerForMotherProvider = val;
                          showProviderStep = val != "نعم";
                        });
                      },
                      validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                    ),
                  ],
                ),

                // ✅ Step 1 - الأب
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 6),
                    Text(
                      "يرجى إدخال معلومات الأب .",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 30),
                    inputFormFieldWithIcon(
                      label: ConstStrings.EnterInformationOfFather,
                      controller: FatherNameController,
                      icon: Icons.person,
                      hint: "أدخل اسم الأب",
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                    ),
                    infoDropdownFormField(
                      label:  ConstStrings.healthStatuOfFather,
                      options: ["بحالة صحية جيدة", "مريض", "متوفى"],
                      selectedValue: selectedHealthStatuOfFather,
                      onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                        return null;
                      },
                    ),
                    inputFormFieldWithIcon(
                      label: ConstStrings.NationalIDforFather,
                      controller: nationalIDforFatherController,
                      icon: Icons.numbers,
                      hint: "أدخل الرقم الوطني",
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
                    ),
                    if (showGuardianStep)
                      yesNoSelectorFormField(
                        label: ConstStrings.IsFatherGuardian + "؟",
                        selectedValue: selectedAnswerForFatherGuardian,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForFatherGuardian = val;
                            if (val == "نعم") showGuardianStep = false;
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                    if (showProviderStep)
                      yesNoSelectorFormField(
                        label: ConstStrings.IsFatherProvider + "؟",
                        selectedValue: selectedAnswerForFatherProvider,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForFatherProvider = val;
                            if (val == "نعم") showProviderStep = false;
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                  ],
                ),

                // ✅ Step 2 - المعيل
                if (showProviderStep)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات المعيل .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      inputFormFieldWithIcon(
                        label: ConstStrings.EnterInformationOfProvider,
                        controller: NameOfProviderController,
                        icon: Icons.person,
                        hint: "أدخل اسم المعيل",
                        validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                      ),
                      infoDropdownFormField(
                        label: ConstStrings.RelationshipOfProvider,
                        options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
                        selectedValue: selectedRelationshipOfProvider,
                        onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
                          return null;
                        },
                      ),
                    ],
                  ),

                // ✅ Step 3 - الوصي
                if (showGuardianStep)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات الوصي .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      inputFormFieldWithIcon(
                        label:  ConstStrings.EnterInformationOfGuardian,
                        controller: NameOfGuardianController,
                        icon: Icons.person,
                        hint: "أدخل اسم الوصي",
                        validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                      ),
                      infoDropdownFormField(
                        label: ConstStrings.relationshipOfGuardian,
                        options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
                        selectedValue: selectedRelationshipOfGuardian,
                        onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
                          return null;
                        },
                      ),
                    ],
                  ),

                // ✅ Step 4 - العائلة
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const SizedBox(height: 6),
                    Text(
                      "يرجى إدخال معلومات العائلة .",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 30),
                    infoDropdownFormField(
                      label:'عدد الأطفال',
                      options: ["1", "2", "3", "4", "5", "6", "7", "8"],
                      selectedValue: selectedNumberOfChildren,
                      onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
                        return null;
                      },
                    ),
                    inputFormFieldWithIcon(
                      label: ConstStrings.HousingInformation,
                      controller: homePlaceController,
                      icon: Icons.location_on,
                      hint: ConstStrings.PlaceOfResidence,
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.HousingStatus,
                      options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
                      selectedValue: selectedHousingStatus,
                      onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
                        return null;
                      },
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.NatureHfHousing,
                      options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
                      selectedValue: selectedNatureHfHousing,
                      onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
                        return null;
                      },
                    ),
                    inputFormFieldWithIcon(
                      label: ConstStrings.ContactInformation,
                      controller: mobileNumberController,
                      icon: Icons.phone_android,
                      hint: ConstStrings.mobileNumberOfGuardian,
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
                    ),
                    inputFormFieldWithIcon(
                      label: "",
                      controller: landlinePhoneNumberController,
                      icon: Icons.phone,
                      hint:ConstStrings.landlinePhoneNumber,
                      validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
                    ),
                  ],
                ),
              ];

              final isLastStep = currentStep == steps.length - 1;

              return Dialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                backgroundColor: ConstColors.gray,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
                  height: screenWidth < 800 ? 500 : 600,
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: [
                        Text(
                          'إضافة طلب كفالة عائلة',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
                        ),
                        const SizedBox(height: 8),
                        const Divider(thickness: 2, color: ConstColors.darkBlue),
                        const SizedBox(height: 20),
                        Expanded(child: ListView(children: [steps[currentStep]])),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: ConstColors.orange,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),

                              ),
                              onPressed: currentStep == 0
                                  ? () => Navigator.pop(context)
                                  : () => setStateDialog(() => currentStep--),
                              icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
                              label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
                            ),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),

                              ),
                              onPressed: () {
                                if (!formKey.currentState!.validate()) return;
                                if (isLastStep) {
                                  // ✅ هنا أرسل البيانات إلى الـ API
                                  Navigator.pop(context);
                                } else {
                                  setStateDialog(() => currentStep++);
                                }
                              },
                              icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
                              label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

}
