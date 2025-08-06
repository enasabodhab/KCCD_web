import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/Save_thing.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../bloc/CreateFamilySponsorshipRequest cubit/CreateFamilySponsorshipRequest_cubit.dart';
import '../../bloc/CreateFamilySponsorshipRequest cubit/CreateFamilySponsorshipRequest_state.dart';
import '../../bloc/SearchByNameOrNumber cubit/SearchByNameOrNumber_cubit.dart';
import '../../bloc/SearchByNameOrNumber cubit/SearchByNameOrNumber_state.dart';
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
  // TextEditingController nameController = TextEditingController();
  // TextEditingController nationalIDforMotherController = TextEditingController();
  // TextEditingController FatherNameController = TextEditingController();
  // TextEditingController nationalIDforFatherController = TextEditingController();
  // TextEditingController NameOfProviderController = TextEditingController();
  // TextEditingController NameOfGuardianController = TextEditingController();
  // TextEditingController homePlaceController = TextEditingController();
  // TextEditingController mobileNumberController = TextEditingController();
  // TextEditingController landlinePhoneNumberController = TextEditingController();
  //
  //
  // String selectedAnswerForMotherProvider = "";
  // String? selectedHealthStatuOfMother ;
  // String selectedAnswerForMotherGuardian = "";
  // String? selectedMaritalStatus ;
  //
  // String selectedAnswerForFatherProvider = "";
  // String? selectedHealthStatuOfFather ;
  // String selectedAnswerForFatherGuardian = "";
  //
  // String? selectedRelationshipOfProvider ;
  //
  // String? selectedRelationshipOfGuardian ;
  //
  // String? selectedNumberOfChildren ;
  // String? selectedNatureHfHousing ;
  // String? selectedHousingStatus ;
  //
  // bool showGuardianDialog = true;
  // bool showProviderDialog = true;
  //
  // bool hideGuardianStep = false;
  // bool hideProviderStep = false;
  @override
  Widget build(BuildContext context) {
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

  Widget ListOfFamilies(){
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(

            maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
            mainAxisExtent: 200
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              buildCardWithOutIcon(

                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 30
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      labeledText(ConstStrings.Provider, "محمد أحمد"),
                      SizedBox(height: 10,),

                      labeledText(ConstStrings.NumberOfChildren, "3"),
                      SizedBox(height: 10,),




                    ],
                  ),
                ),

              )

                  .animate()
                  .fade(delay: (100 * index).ms, duration: 300.ms)
                  .scale(begin: Offset(0.95, 0.95)),
              Positioned(
                bottom: 20,
                left: 20,
                child: TextButton(
                  onPressed: () {
                    Navigat_To(context, SponsorshipAdminGuaranteeRequestsFamilyInformationScreen(familyId:1,));
                  },
                  child: Text(ConstStrings.Details,
                    // style: TextStyle(color:ConstColors.orange),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );

  }

// //   // // void showFamilyInformationWizard(BuildContext context) {
// //   // //   int currentStep = 0;
// //   // //
// //   // //   String selectedAnswerForMotherGuardian = '';
// //   // //   String selectedAnswerForMotherProvider = '';
// //   // //   String selectedAnswerForFatherGuardian = '';
// //   // //   String selectedAnswerForFatherProvider = '';
// //   // //   String selectedAnswerForGuardianProvider = '';
// //   // //   String selectedAnswerProvider = '';
// //   // //
// //   // //
// //   // //   bool showGuardianStep = true;
// //   // //   bool showProviderStep = true;
// //   // //   bool showProvider = false;
// //   // //
// //   // //
// //   // //   final formKey = GlobalKey<FormState>();
// //   // //
// //   // //   // Controllers
// //   // //   final TextEditingController nameController = TextEditingController();
// //   // //   final TextEditingController FatherNameController = TextEditingController();
// //   // //   final TextEditingController nationalIDforMotherController = TextEditingController();
// //   // //   final TextEditingController nationalIDforFatherController = TextEditingController();
// //   // //   final TextEditingController NameOfProviderController = TextEditingController();
// //   // //   final TextEditingController NameOfGuardianController = TextEditingController();
// //   // //   final TextEditingController homePlaceController = TextEditingController();
// //   // //   final TextEditingController mobileNumberController = TextEditingController();
// //   // //   final TextEditingController landlinePhoneNumberController = TextEditingController();
// //   // //
// //   // //   String? selectedMaritalStatus;
// //   // //   String? selectedHealthStatuOfMother;
// //   // //   String? selectedHealthStatuOfFather;
// //   // //   String? selectedRelationshipOfProvider;
// //   // //   String? selectedRelationshipOfGuardian;
// //   // //   String? selectedNumberOfChildren;
// //   // //   String? selectedHousingStatus;
// //   // //   String? selectedNatureHfHousing;
// //   // //
// //   // //   final List<String> titles = [
// //   // //     ConstStrings.EnterInformationOfMother,
// //   // //     ConstStrings.EnterInformationOfFather,
// //   // //     ConstStrings.EnterInformationOfProvider,
// //   // //     ConstStrings.EnterInformationOfGuardian,
// //   // //     ConstStrings.EnterInformationOfFamily,
// //   // //   ];
// //   // //   final screenWidth = MediaQuery.of(context).size.width;
// //   // //
// //   // //   showDialog(
// //   // //     context: context,
// //   // //     builder: (context) {
// //   // //       return Directionality(
// //   // //         textDirection: TextDirection.rtl,
// //   // //         child: StatefulBuilder(
// //   // //           builder: (context, setStateDialog) {
// //   // //             final List<Widget> steps = [
// //   // //
// //   // //               // ✅ Step 0 - الأم
// //   // //               Column(
// //   // //                 crossAxisAlignment: CrossAxisAlignment.start,
// //   // //                 children: [
// //   // //                   const SizedBox(height: 6),
// //   // //                   Text(
// //   // //                     "يرجى إدخال معلومات الأم .",
// //   // //                     style: TextStyle(color: Colors.grey[600]),
// //   // //                   ),
// //   // //                   const SizedBox(height: 30),
// //   // //                   yesNoSelectorFormField(
// //   // //                     label: ConstStrings.IsMotherGuardian + "؟",
// //   // //                     selectedValue: selectedAnswerForMotherGuardian,
// //   // //                     onChanged: (val) {
// //   // //                       setStateDialog(() {
// //   // //                         selectedAnswerForMotherGuardian = val;
// //   // //                         showGuardianStep = val != "نعم";
// //   // //                       });
// //   // //                     },
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                   ),
// //   // //                   if (showGuardianStep)
// //   // //                     inputFormFieldWithIcon(
// //   // //                     label: ConstStrings.MotherName,
// //   // //                     controller: nameController,
// //   // //                     icon: Icons.person,
// //   // //                     hint: "أدخل اسم الأم",
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   // //                   ),
// //   // //                   infoDropdownFormField(
// //   // //                     label: ConstStrings.MaritalStatus,
// //   // //                     options: ["متزوجة", "مطلقة", "أرملة"],
// //   // //                     selectedValue: selectedMaritalStatus,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   infoDropdownFormField(
// //   // //                     label: ConstStrings.healthStatuOfMother,
// //   // //                     options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
// //   // //                     selectedValue: selectedHealthStatuOfMother,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   inputFormFieldWithIcon(
// //   // //                     label:ConstStrings.NationalIDforMother,
// //   // //                     controller: nationalIDforMotherController,
// //   // //                     icon: Icons.numbers,
// //   // //                     hint: "أدخل الرقم الوطني",
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //   // //                   ),
// //   // //
// //   // //                   yesNoSelectorFormField(
// //   // //                     label:  ConstStrings.IsMotherProvider + "؟",
// //   // //                     selectedValue: selectedAnswerForMotherProvider,
// //   // //                     onChanged: (val) {
// //   // //                       setStateDialog(() {
// //   // //                         selectedAnswerForMotherProvider = val;
// //   // //                         showProviderStep = val != "نعم";
// //   // //                       });
// //   // //                     },
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                   ),
// //   // //                 ],
// //   // //               ),
// //   // //
// //   // //               // ✅ Step 1 - الأب
// //   // //               Column(
// //   // //                 crossAxisAlignment: CrossAxisAlignment.start,
// //   // //
// //   // //                 children: [
// //   // //                   const SizedBox(height: 6),
// //   // //                   Text(
// //   // //                     "يرجى إدخال معلومات الأب .",
// //   // //                     style: TextStyle(color: Colors.grey[600]),
// //   // //                   ),
// //   // //                   const SizedBox(height: 30),
// //   // //                   if (showGuardianStep)
// //   // //                     yesNoSelectorFormField(
// //   // //                       label: ConstStrings.IsFatherGuardian + "؟",
// //   // //                       selectedValue: selectedAnswerForFatherGuardian,
// //   // //                       onChanged: (val) {
// //   // //                         setStateDialog(() {
// //   // //                           // selectedAnswerForFatherGuardian = val;
// //   // //                           // if (val == "نعم") showGuardianStep = false;
// //   // //                           selectedAnswerForFatherGuardian = val;
// //   // //                           showGuardianStep = val != "نعم";
// //   // //
// //   // //                         });
// //   // //                       },
// //   // //                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                     ),
// //   // //                   if (showGuardianStep)
// //   // //                     inputFormFieldWithIcon(
// //   // //                     label: ConstStrings.EnterInformationOfFather,
// //   // //                     controller: FatherNameController,
// //   // //                     icon: Icons.person,
// //   // //                     hint: "أدخل اسم الأب",
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   // //                   ),
// //   // //                   infoDropdownFormField(
// //   // //                     label:  ConstStrings.healthStatuOfFather,
// //   // //                     options: ["بحالة صحية جيدة", "مريض", "متوفى"],
// //   // //                     selectedValue: selectedHealthStatuOfFather,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   inputFormFieldWithIcon(
// //   // //                     label: ConstStrings.NationalIDforFather,
// //   // //                     controller: nationalIDforFatherController,
// //   // //                     icon: Icons.numbers,
// //   // //                     hint: "أدخل الرقم الوطني",
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //   // //                   ),
// //   // //
// //   // //                   if (showProviderStep)
// //   // //                     yesNoSelectorFormField(
// //   // //                       label: ConstStrings.IsFatherProvider + "؟",
// //   // //                       selectedValue: selectedAnswerForFatherProvider,
// //   // //                       onChanged: (val) {
// //   // //                         setStateDialog(() {
// //   // //                           // selectedAnswerForFatherProvider = val;
// //   // //                           // if (val == "نعم") showProviderStep = false;
// //   // //                           selectedAnswerForFatherProvider = val;
// //   // //                           showProviderStep = val != "نعم";
// //   // //                         });
// //   // //                       },
// //   // //                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                     ),
// //   // //                 ],
// //   // //               ),
// //   // //               // ✅ Step 2 - الوصي
// //   // //               if (showGuardianStep)
// //   // //                 Column(
// //   // //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   // //
// //   // //                   children: [
// //   // //                     const SizedBox(height: 6),
// //   // //                     Text(
// //   // //                       "يرجى إدخال معلومات الوصي .",
// //   // //                       style: TextStyle(color: Colors.grey[600]),
// //   // //                     ),
// //   // //                     const SizedBox(height: 30),
// //   // //                     inputFormFieldWithIcon(
// //   // //                       label:  ConstStrings.EnterInformationOfGuardian,
// //   // //                       controller: NameOfGuardianController,
// //   // //                       icon: Icons.person,
// //   // //                       hint: "أدخل اسم الوصي",
// //   // //                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   // //                     ),
// //   // //                     infoDropdownFormField(
// //   // //                       label: ConstStrings.relationshipOfGuardian,
// //   // //                       options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
// //   // //                       selectedValue: selectedRelationshipOfGuardian,
// //   // //                       onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
// //   // //                       validator: (value) {
// //   // //                         if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //   // //                         return null;
// //   // //                       },
// //   // //                     ),
// //   // //                     if (showProviderStep)
// //   // //                       yesNoSelectorFormField(
// //   // //                         label: 'هل الوصي هو المعيل' + "؟",
// //   // //                         selectedValue: selectedAnswerForGuardianProvider,
// //   // //                         onChanged: (val) {
// //   // //                           setStateDialog(() {
// //   // //                             // selectedAnswerForFatherProvider = val;
// //   // //                             // if (val == "نعم") showProviderStep = false;
// //   // //                             selectedAnswerForGuardianProvider = val;
// //   // //                             showProviderStep = val != "نعم";
// //   // //                           });
// //   // //                         },
// //   // //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                       ),
// //   // //                   ],
// //   // //                 ),
// //   // //               // ✅ Step 3 - المعيل
// //   // //               if (showProviderStep)
// //   // //                 Column(
// //   // //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   // //
// //   // //                   children: [
// //   // //                     const SizedBox(height: 6),
// //   // //                       yesNoSelectorFormField(
// //   // //                         label: 'هل يوجد للعائلة معيل..؟' ,
// //   // //                         selectedValue: selectedAnswerProvider,
// //   // //                         onChanged: (val) {
// //   // //                           setStateDialog(() {
// //   // //                             // selectedAnswerProvider = val;
// //   // //                             // if (val == "نعم") showProvider = false;
// //   // //                             selectedAnswerProvider = val;
// //   // //                             showProvider = val != "لا";
// //   // //                           });
// //   // //                         },
// //   // //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   // //                       ),
// //   // //                     if (showProvider)
// //   // //                       Column(
// //   // //                         crossAxisAlignment: CrossAxisAlignment.start,
// //   // //
// //   // //                         children: [
// //   // //                           Text(
// //   // //                             "يرجى إدخال معلومات المعيل .",
// //   // //                             style: TextStyle(color: Colors.grey[600]),
// //   // //                           ),
// //   // //                           const SizedBox(height: 30),
// //   // //                           inputFormFieldWithIcon(
// //   // //                             label: ConstStrings.EnterInformationOfProvider,
// //   // //                             controller: NameOfProviderController,
// //   // //                             icon: Icons.person,
// //   // //                             hint: "أدخل اسم المعيل",
// //   // //                             validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   // //                           ),
// //   // //                           infoDropdownFormField(
// //   // //                             label: ConstStrings.RelationshipOfProvider,
// //   // //                             options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
// //   // //                             selectedValue: selectedRelationshipOfProvider,
// //   // //                             onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
// //   // //                             validator: (value) {
// //   // //                               if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //   // //                               return null;
// //   // //                             },
// //   // //                           ),
// //   // //                         ],
// //   // //                       ),
// //   // //
// //   // //
// //   // //
// //   // //                   ],
// //   // //                 ),
// //   // //
// //   // //
// //   // //
// //   // //               // ✅ Step 4 - العائلة
// //   // //               Column(
// //   // //                 crossAxisAlignment: CrossAxisAlignment.start,
// //   // //
// //   // //                 children: [
// //   // //                   const SizedBox(height: 6),
// //   // //                   Text(
// //   // //                     "يرجى إدخال معلومات العائلة .",
// //   // //                     style: TextStyle(color: Colors.grey[600]),
// //   // //                   ),
// //   // //                   const SizedBox(height: 30),
// //   // //                   infoDropdownFormField(
// //   // //                     label:'عدد الأطفال',
// //   // //                     options: ["1", "2", "3", "4", "5", "6", "7", "8"],
// //   // //                     selectedValue: selectedNumberOfChildren,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   inputFormFieldWithIcon(
// //   // //                     label: ConstStrings.HousingInformation,
// //   // //                     controller: homePlaceController,
// //   // //                     icon: Icons.location_on,
// //   // //                     hint: ConstStrings.PlaceOfResidence,
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
// //   // //                   ),
// //   // //                   infoDropdownFormField(
// //   // //                     label: ConstStrings.HousingStatus,
// //   // //                     options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
// //   // //                     selectedValue: selectedHousingStatus,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   infoDropdownFormField(
// //   // //                     label: ConstStrings.NatureHfHousing,
// //   // //                     options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
// //   // //                     selectedValue: selectedNatureHfHousing,
// //   // //                     onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
// //   // //                     validator: (value) {
// //   // //                       if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
// //   // //                       return null;
// //   // //                     },
// //   // //                   ),
// //   // //                   inputFormFieldWithIcon(
// //   // //                     label: ConstStrings.ContactInformation,
// //   // //                     controller: mobileNumberController,
// //   // //                     icon: Icons.phone_android,
// //   // //                     hint: ConstStrings.mobileNumberOfGuardian,
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //   // //                   ),
// //   // //                   inputFormFieldWithIcon(
// //   // //                     label: "",
// //   // //                     controller: landlinePhoneNumberController,
// //   // //                     icon: Icons.phone,
// //   // //                     hint:ConstStrings.landlinePhoneNumber,
// //   // //                     validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
// //   // //                   ),
// //   // //                 ],
// //   // //               ),
// //   // //             ];
// //   // //
// //   // //             final isLastStep = currentStep == steps.length - 1;
// //   // //
// //   // //             return Dialog(
// //   // //               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //   // //               backgroundColor: ConstColors.gray,
// //   // //               child: Container(
// //   // //                 padding: const EdgeInsets.all(20),
// //   // //                 width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
// //   // //                 height: screenWidth < 800 ? 500 : 600,
// //   // //                 child: Form(
// //   // //                   key: formKey,
// //   // //                   child: Column(
// //   // //                     children: [
// //   // //                       Text(
// //   // //                         'إضافة طلب كفالة عائلة',
// //   // //                         style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
// //   // //                       ),
// //   // //                       const SizedBox(height: 8),
// //   // //                       const Divider(thickness: 2, color: ConstColors.darkBlue),
// //   // //                       const SizedBox(height: 20),
// //   // //                       Expanded(child: ListView(children: [steps[currentStep]])),
// //   // //                       const SizedBox(height: 20),
// //   // //                       Row(
// //   // //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //   // //                         children: [
// //   // //                           ElevatedButton.icon(
// //   // //                             style: ElevatedButton.styleFrom(
// //   // //                                 backgroundColor: ConstColors.orange,
// //   // //                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //   // //                               padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //   // //
// //   // //                             ),
// //   // //                             onPressed: currentStep == 0
// //   // //                                 ? () => Navigator.pop(context)
// //   // //                                 : () => setStateDialog(() => currentStep--),
// //   // //                             icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
// //   // //                             label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
// //   // //                           ),
// //   // //                           ElevatedButton.icon(
// //   // //                             style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange,
// //   // //                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //   // //                               padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //   // //
// //   // //                             ),
// //   // //                             onPressed: () {
// //   // //                               if (!formKey.currentState!.validate()) return;
// //   // //                               if (isLastStep) {
// //   // //                                 // ✅ هنا أرسل البيانات إلى الـ API
// //   // //                                 Navigator.pop(context);
// //   // //                               } else {
// //   // //                                 setStateDialog(() => currentStep++);
// //   // //                               }
// //   // //                             },
// //   // //                             icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
// //   // //                             label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
// //   // //                           ),
// //   // //                         ],
// //   // //                       )
// //   // //                     ],
// //   // //                   ),
// //   // //                 ),
// //   // //               ),
// //   // //             );
// //   // //           },
// //   // //         ),
// //   // //       );
// //   // //     },
// //   // //   );
// //   // // }
// //   // void showFamilyInformationWizard(BuildContext context) {
// //   //   int currentStep = 0;
// //   //
// //   //   String selectedAnswerForMotherGuardian = '';
// //   //   String selectedAnswerForMotherProvider = '';
// //   //   String selectedAnswerForFatherGuardian = '';
// //   //   String selectedAnswerForFatherProvider = '';
// //   //   String selectedAnswerForGuardianProvider = '';
// //   //   String selectedAnswerProvider = '';
// //   //
// //   //   String? selectedFamilyId;
// //   //   String searchQuery = '';
// //   //
// //   //
// //   //
// //   //   bool showGuardianStep = true;
// //   //   bool showProviderStep = true;
// //   //   bool showProvider = false;
// //   //   bool showFatherName = true;
// //   //   bool showFamilySelectionError = false; // ضفها قبل showDialog
// //   //
// //   //
// //   //
// //   //   final formKey = GlobalKey<FormState>();
// //   //
// //   //   // Controllers
// //   //   final TextEditingController nameController = TextEditingController();
// //   //   final TextEditingController FatherNameController = TextEditingController();
// //   //   final TextEditingController nationalIDforMotherController = TextEditingController();
// //   //   final TextEditingController nationalIDforFatherController = TextEditingController();
// //   //   final TextEditingController NameOfProviderController = TextEditingController();
// //   //   final TextEditingController NameOfGuardianController = TextEditingController();
// //   //   final TextEditingController homePlaceController = TextEditingController();
// //   //   final TextEditingController mobileNumberController = TextEditingController();
// //   //   final TextEditingController landlinePhoneNumberController = TextEditingController();
// //   //
// //   //   String? selectedMaritalStatus;
// //   //   String? selectedHealthStatuOfMother;
// //   //   String? selectedHealthStatuOfFather;
// //   //   String? selectedRelationshipOfProvider;
// //   //   String? selectedRelationshipOfGuardian;
// //   //   String? selectedNumberOfChildren;
// //   //   String? selectedHousingStatus;
// //   //   String? selectedNatureHfHousing;
// //   //
// //   //   final List<String> titles = [
// //   //     ConstStrings.EnterInformationOfMother,
// //   //     ConstStrings.EnterInformationOfFather,
// //   //     ConstStrings.EnterInformationOfProvider,
// //   //     ConstStrings.EnterInformationOfGuardian,
// //   //     ConstStrings.EnterInformationOfFamily,
// //   //   ];
// //   //   final screenWidth = MediaQuery.of(context).size.width;
// //   //
// //   //   showDialog(
// //   //     context: context,
// //   //     builder: (context) {
// //   //       return BlocProvider(
// //   //         create: (context) =>SearchByNameOrNumberCubit() ,
// //   //
// //   //         child: Directionality(
// //   //           textDirection: TextDirection.rtl,
// //   //           child: StatefulBuilder(
// //   //             builder: (context, setStateDialog) {
// //   //               final List<Widget> steps = [
// //   //
// //   //
// //   //
// //   //                 Column(
// //   //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   //                   children: [
// //   //                     const SizedBox(height: 6),
// //   //                     Text(
// //   //                       "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
// //   //                       style: TextStyle(color: Colors.grey[600]),
// //   //                     ),
// //   //                     const SizedBox(height: 30),
// //   //                     TextFormField(
// //   //                       decoration: InputDecoration(
// //   //                         hintText: 'ابحث عن الوصي...',
// //   //                         prefixIcon: Icon(Icons.search),
// //   //                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //   //                       ),
// //   //                       onChanged: (value) {
// //   //                         searchQuery = value;
// //   //
// //   //                         SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
// //   //                       },
// //   //                     ),
// //   //                     const SizedBox(height: 16),
// //   //
// //   //                     BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
// //   //                       builder: (context, state) {
// //   //                         if (state is SearchByNameOrNumberLoadingState) {
// //   //                           return const Center(child: CircularProgressIndicator());
// //   //                         }
// //   //
// //   //                         if (state is SearchByNameOrNumberErrorState) {
// //   //                           return Center(child: Text(state.error));
// //   //                         }
// //   //                         if (state is SearchByNameOrNumberSuccessState) {
// //   //                           final users = SearchByNameOrNumberCubit
// //   //                               .get(context)
// //   //                               .searchByNameOrNumberModel
// //   //                               .users ?? [];
// //   //
// //   //                           if (users.isEmpty) {
// //   //                             return const Text("لا توجد نتائج");
// //   //                           }
// //   //
// //   //                           return Column(
// //   //                             children: users.map((user) {
// //   //                               final isSelected = selectedFamilyId ==
// //   //                                   user.id.toString();
// //   //
// //   //                               return GestureDetector(
// //   //
// //   //                                 onTap: () {
// //   //                                   setStateDialog(() {
// //   //                                     saveThing.user_Id=user.id;
// //   //                                     print('${saveThing.user_Id}'+user.FullName+user.PhoneNumber);
// //   //                                     if (selectedFamilyId == user.id.toString()) {
// //   //                                       selectedFamilyId = null;
// //   //                                     } else {
// //   //                                       selectedFamilyId = user.id.toString();
// //   //                                     }
// //   //                                     showFamilySelectionError = false;
// //   //                                   });
// //   //                                 },
// //   //
// //   //                                 child: Card(
// //   //                                   color: isSelected
// //   //                                       ? Colors.orange[100]
// //   //                                       : Colors.white,
// //   //                                   elevation: 3,
// //   //                                   shape: RoundedRectangleBorder(
// //   //                                     borderRadius: BorderRadius.circular(10),
// //   //                                     side: BorderSide(
// //   //                                       color: isSelected
// //   //                                           ? ConstColors.orange
// //   //                                           : Colors.grey[300]!,
// //   //                                       width: 1,
// //   //                                     ),
// //   //                                   ),
// //   //                                   child: ListTile(
// //   //                                     leading: CircleAvatar(
// //   //                                       backgroundColor: isSelected
// //   //                                           ? ConstColors.orange
// //   //                                           : Colors.grey[300],
// //   //                                       child: isSelected
// //   //                                           ? const Icon(
// //   //                                           Icons.check, color: Colors.white)
// //   //                                           : const Icon(
// //   //                                           Icons.person, color: Colors.white),
// //   //                                     ),
// //   //                                     title: Text(
// //   //                                       user.FullName,
// //   //                                       style: const TextStyle(
// //   //                                           fontWeight: FontWeight.bold),
// //   //                                     ),
// //   //                                     subtitle: Text(
// //   //                                         "رقم الموبايل: ${user.PhoneNumber}"),
// //   //                                   ),
// //   //                                 ),
// //   //                               );
// //   //                             }).toList(),
// //   //                           );
// //   //                         }
// //   //                         return const SizedBox();
// //   //                       },
// //   //                     ),
// //   //
// //   //                     if (showFamilySelectionError)
// //   //                       const Padding(
// //   //                         padding: EdgeInsets.only(top: 8),
// //   //                         child: Text(
// //   //                           "يرجى اختيار عائلة للمتابعة",
// //   //                           style: TextStyle(color: Colors.red),
// //   //                         ),
// //   //                       ),
// //   //                   ],
// //   //                 ),
// //   //
// //   //
// //   //                 // ✅ Step 0 - الأم
// //   //                 Column(
// //   //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   //                   children: [
// //   //                     const SizedBox(height: 6),
// //   //                     Text(
// //   //                       "يرجى إدخال معلومات الأم .",
// //   //                       style: TextStyle(color: Colors.grey[600]),
// //   //                     ),
// //   //                     const SizedBox(height: 30),
// //   //                     yesNoSelectorFormField(
// //   //                       label: ConstStrings.IsMotherGuardian + "؟",
// //   //                       selectedValue: selectedAnswerForMotherGuardian,
// //   //                       onChanged: (val) {
// //   //                         setStateDialog(() {
// //   //                           selectedAnswerForMotherGuardian = val;
// //   //                           showGuardianStep = val != "نعم";
// //   //                         });
// //   //                       },
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                     ),
// //   //                     if (showGuardianStep)
// //   //                       inputFormFieldWithIcon(
// //   //                         label: ConstStrings.MotherName,
// //   //                         controller: nameController,
// //   //                         icon: Icons.person,
// //   //                         hint: "أدخل اسم الأم",
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   //                       ),
// //   //                     infoDropdownFormField(
// //   //                       label: ConstStrings.MaritalStatus,
// //   //                       options: ["متزوجة", "مطلقة", "أرملة"],
// //   //                       selectedValue: selectedMaritalStatus,
// //   //                       onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //                     infoDropdownFormField(
// //   //                       label: ConstStrings.healthStatuOfMother,
// //   //                       options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
// //   //                       selectedValue: selectedHealthStatuOfMother,
// //   //                       onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //                     inputFormFieldWithIcon(
// //   //                       label:ConstStrings.NationalIDforMother,
// //   //                       controller: nationalIDforMotherController,
// //   //                       icon: Icons.numbers,
// //   //                       hint: "أدخل الرقم الوطني",
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //   //                     ),
// //   //
// //   //                     yesNoSelectorFormField(
// //   //                       label:  ConstStrings.IsMotherProvider + "؟",
// //   //                       selectedValue: selectedAnswerForMotherProvider,
// //   //                       onChanged: (val) {
// //   //                         setStateDialog(() {
// //   //                           selectedAnswerForMotherProvider = val;
// //   //                           showProviderStep = val != "نعم";
// //   //                         });
// //   //                       },
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                     ),
// //   //                   ],
// //   //                 ),
// //   //
// //   //                 // ✅ Step 1 - الأب
// //   //                 Column(
// //   //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   //
// //   //                   children: [
// //   //                     const SizedBox(height: 6),
// //   //                     Text(
// //   //                       "يرجى إدخال معلومات الأب .",
// //   //                       style: TextStyle(color: Colors.grey[600]),
// //   //                     ),
// //   //                     const SizedBox(height: 30),
// //   //                     if (showGuardianStep)
// //   //                       yesNoSelectorFormField(
// //   //                         label: ConstStrings.IsFatherGuardian + "؟",
// //   //                         selectedValue: selectedAnswerForFatherGuardian,
// //   //                         onChanged: (val) {
// //   //                           setStateDialog(() {
// //   //                             // selectedAnswerForFatherGuardian = val;
// //   //                             // if (val == "نعم") showGuardianStep = false;
// //   //                             selectedAnswerForFatherGuardian = val;
// //   //                             // showGuardianStep = val != "نعم";
// //   //                             showFatherName = val != 'نعم';
// //   //
// //   //                           });
// //   //                         },
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                       ),
// //   //                     if (showFatherName)
// //   //                       inputFormFieldWithIcon(
// //   //                         label: ConstStrings.EnterInformationOfFather,
// //   //                         controller: FatherNameController,
// //   //                         icon: Icons.person,
// //   //                         hint: "أدخل اسم الأب",
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   //                       ),
// //   //                     infoDropdownFormField(
// //   //                       label:  ConstStrings.healthStatuOfFather,
// //   //                       options: ["بحالة صحية جيدة", "مريض", "متوفى"],
// //   //                       selectedValue: selectedHealthStatuOfFather,
// //   //                       onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //                     inputFormFieldWithIcon(
// //   //                       label: ConstStrings.NationalIDforFather,
// //   //                       controller: nationalIDforFatherController,
// //   //                       icon: Icons.numbers,
// //   //                       hint: "أدخل الرقم الوطني",
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //   //                     ),
// //   //
// //   //                     if (showProviderStep)
// //   //                       yesNoSelectorFormField(
// //   //                         label: ConstStrings.IsFatherProvider + "؟",
// //   //                         selectedValue: selectedAnswerForFatherProvider,
// //   //                         onChanged: (val) {
// //   //                           setStateDialog(() {
// //   //                             // selectedAnswerForFatherProvider = val;
// //   //                             // if (val == "نعم") showProviderStep = false;
// //   //                             selectedAnswerForFatherProvider = val;
// //   //                             // showProviderStep = val != "نعم";
// //   //                           });
// //   //                         },
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                       ),
// //   //                   ],
// //   //                 ),
// //   //                 // ✅ Step 2 - الوصي
// //   //                 if (showGuardianStep)
// //   //                   Column(
// //   //                     crossAxisAlignment: CrossAxisAlignment.start,
// //   //
// //   //                     children: [
// //   //                       const SizedBox(height: 6),
// //   //                       Text(
// //   //                         "يرجى إدخال معلومات الوصي .",
// //   //                         style: TextStyle(color: Colors.grey[600]),
// //   //                       ),
// //   //                       const SizedBox(height: 30),
// //   //                       inputFormFieldWithIcon(
// //   //                         label:  ConstStrings.EnterInformationOfGuardian,
// //   //                         controller: NameOfGuardianController,
// //   //                         icon: Icons.person,
// //   //                         hint: "أدخل اسم الوصي",
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   //                       ),
// //   //                       infoDropdownFormField(
// //   //                         label: ConstStrings.relationshipOfGuardian,
// //   //                         options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
// //   //                         selectedValue: selectedRelationshipOfGuardian,
// //   //                         onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
// //   //                         validator: (value) {
// //   //                           if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //   //                           return null;
// //   //                         },
// //   //                       ),
// //   //                       if (showProviderStep)
// //   //                         yesNoSelectorFormField(
// //   //                           label: 'هل الوصي هو المعيل' + "؟",
// //   //                           selectedValue: selectedAnswerForGuardianProvider,
// //   //                           onChanged: (val) {
// //   //                             setStateDialog(() {
// //   //                               // selectedAnswerForFatherProvider = val;
// //   //                               // if (val == "نعم") showProviderStep = false;
// //   //                               selectedAnswerForGuardianProvider = val;
// //   //                               // showProviderStep = val != "نعم";
// //   //                             });
// //   //                           },
// //   //                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                         ),
// //   //                     ],
// //   //                   ),
// //   //                 if (showProviderStep)
// //   //                   Column(
// //   //                     crossAxisAlignment: CrossAxisAlignment.start,
// //   //
// //   //                     children: [
// //   //                       const SizedBox(height: 6),
// //   //                       yesNoSelectorFormField(
// //   //                         label: 'هل يوجد للعائلة معيل..؟' ,
// //   //                         selectedValue: selectedAnswerProvider,
// //   //                         onChanged: (val) {
// //   //                           setStateDialog(() {
// //   //                             // selectedAnswerProvider = val;
// //   //                             // if (val == "نعم") showProvider = false;
// //   //                             selectedAnswerProvider = val;
// //   //                             showProvider = val != "لا";
// //   //                           });
// //   //                         },
// //   //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //   //                       ),
// //   //                       if (showProvider)
// //   //                         Column(
// //   //                           crossAxisAlignment: CrossAxisAlignment.start,
// //   //
// //   //                           children: [
// //   //                             Text(
// //   //                               "يرجى إدخال معلومات المعيل .",
// //   //                               style: TextStyle(color: Colors.grey[600]),
// //   //                             ),
// //   //                             const SizedBox(height: 30),
// //   //                             inputFormFieldWithIcon(
// //   //                               label: ConstStrings.EnterInformationOfProvider,
// //   //                               controller: NameOfProviderController,
// //   //                               icon: Icons.person,
// //   //                               hint: "أدخل اسم المعيل",
// //   //                               validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //   //                             ),
// //   //                             infoDropdownFormField(
// //   //                               label: ConstStrings.RelationshipOfProvider,
// //   //                               options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
// //   //                               selectedValue: selectedRelationshipOfProvider,
// //   //                               onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
// //   //                               validator: (value) {
// //   //                                 if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //   //                                 return null;
// //   //                               },
// //   //                             ),
// //   //                           ],
// //   //                         ),
// //   //
// //   //
// //   //
// //   //                     ],
// //   //                   ),
// //   //
// //   //
// //   //
// //   //                 // ✅ Step 4 - العائلة
// //   //                 Column(
// //   //                   crossAxisAlignment: CrossAxisAlignment.start,
// //   //
// //   //                   children: [
// //   //                     const SizedBox(height: 6),
// //   //                     Text(
// //   //                       "يرجى إدخال معلومات العائلة .",
// //   //                       style: TextStyle(color: Colors.grey[600]),
// //   //                     ),
// //   //                     const SizedBox(height: 30),
// //   //                     infoDropdownFormField(
// //   //                       label:'عدد الأطفال',
// //   //                       options: ["1", "2", "3", "4", "5", "6", "7", "8"],
// //   //                       selectedValue: selectedNumberOfChildren,
// //   //                       onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //                     inputFormFieldWithIcon(
// //   //                       label: ConstStrings.HousingInformation,
// //   //                       controller: homePlaceController,
// //   //                       icon: Icons.location_on,
// //   //                       hint: ConstStrings.PlaceOfResidence,
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
// //   //                     ),
// //   //                     infoDropdownFormField(
// //   //                       label: ConstStrings.HousingStatus,
// //   //                       options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
// //   //                       selectedValue: selectedHousingStatus,
// //   //                       onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //                     infoDropdownFormField(
// //   //                       label: ConstStrings.NatureHfHousing,
// //   //                       options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
// //   //                       selectedValue: selectedNatureHfHousing,
// //   //                       onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
// //   //                       validator: (value) {
// //   //                         if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
// //   //                         return null;
// //   //                       },
// //   //                     ),
// //   //
// //   //                     inputFormFieldWithIcon(
// //   //                       label: ConstStrings.ContactInformation,
// //   //                       controller: landlinePhoneNumberController,
// //   //                       icon: Icons.phone,
// //   //                       hint:ConstStrings.landlinePhoneNumber,
// //   //                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
// //   //                     ),
// //   //                   ],
// //   //                 ),
// //   //               ];
// //   //
// //   //               final isLastStep = currentStep == steps.length - 1;
// //   //
// //   //               return Dialog(
// //   //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //   //                 backgroundColor: ConstColors.gray,
// //   //                 child: Container(
// //   //                   padding: const EdgeInsets.all(20),
// //   //                   width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
// //   //                   height: screenWidth < 800 ? 500 : 600,
// //   //                   child: Form(
// //   //                     key: formKey,
// //   //                     child: Column(
// //   //                       children: [
// //   //                         Text(
// //   //                           'إضافة طلب كفالة عائلة',
// //   //                           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
// //   //                         ),
// //   //                         const SizedBox(height: 8),
// //   //                         const Divider(thickness: 2, color: ConstColors.darkBlue),
// //   //                         const SizedBox(height: 20),
// //   //                         Expanded(child: ListView(children: [steps[currentStep]])),
// //   //                         const SizedBox(height: 20),
// //   //                         Row(
// //   //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //   //                           children: [
// //   //                             ElevatedButton.icon(
// //   //                               style: ElevatedButton.styleFrom(
// //   //                                 backgroundColor: ConstColors.orange,
// //   //                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //   //                                 padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //   //
// //   //                               ),
// //   //                               onPressed: currentStep == 0
// //   //                                   ? () => Navigator.pop(context)
// //   //                                   : () => setStateDialog(() => currentStep--),
// //   //                               icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
// //   //                               label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
// //   //                             ),
// //   //                             ElevatedButton.icon(
// //   //                               style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange,
// //   //                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //   //                                 padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //   //
// //   //                               ),
// //   //                               onPressed: () {
// //   //                                 if (!formKey.currentState!.validate()) return;
// //   //
// //   //                                 // تحقق من اختيار العائلة بالخطوة الأولى
// //   //                                 if (currentStep == 0 && selectedFamilyId == null) {
// //   //                                   setStateDialog(() {
// //   //                                     showFamilySelectionError = true;
// //   //                                   });
// //   //                                   return;
// //   //                                 }
// //   //
// //   //
// //   //                                 // تنفيذ منطق الإخفاء عند الانتقال
// //   //                                 if (currentStep == 1) {
// //   //                                   if (selectedAnswerForMotherGuardian == "نعم") {
// //   //                                     showGuardianStep = false;
// //   //                                   }
// //   //                                   if (selectedAnswerForMotherProvider == "نعم") {
// //   //                                     showProviderStep = false;
// //   //                                   }
// //   //                                 }
// //   //                                 if (currentStep == 2) {
// //   //                                   if (selectedAnswerForFatherGuardian == "نعم") {
// //   //                                     showGuardianStep = false;
// //   //                                   }
// //   //                                   if (selectedAnswerForFatherProvider == "نعم") {
// //   //                                     showProviderStep = false;
// //   //                                   }
// //   //                                 }
// //   //
// //   //                                 if (currentStep == 3) {
// //   //                                   if (selectedAnswerForGuardianProvider == "نعم") {
// //   //                                     showProviderStep = false;
// //   //                                   }
// //   //                                 }
// //   //
// //   //                                 if (isLastStep) {
// //   //                                   Navigator.pop(context);
// //   //                                 } else {
// //   //                                   setStateDialog(() => currentStep++);
// //   //                                 }
// //   //                               },
// //   //
// //   //                               icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
// //   //                               label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
// //   //                             ),
// //   //                           ],
// //   //                         )
// //   //                       ],
// //   //                     ),
// //   //                   ),
// //   //                 ),
// //   //               );
// //   //             },
// //   //           ),
// //   //         ),
// //   //       );
// //   //     },
// //   //   );
// //   // }
// //   void showFamilyInformationWizard(BuildContext context) {
// //     int currentStep = 0;
// //
// //     String selectedAnswerForMotherGuardian = '';
// //     String selectedAnswerForMotherProvider = '';
// //     String selectedAnswerForFatherGuardian = '';
// //     String selectedAnswerForFatherProvider = '';
// //     String selectedAnswerForGuardianProvider = '';
// //     String selectedAnswerProvider = '';
// //
// //     String? selectedFamilyId;
// //     String searchQuery = '';
// //
// //     bool showGuardianStep = true;
// //     bool showProviderStep = true;
// //     bool showProvider = false;
// //     bool showFatherName = true;
// //     bool showFamilySelectionError = false;
// //
// //     final formKey = GlobalKey<FormState>();
// //
// //     // Controllers
// //     final TextEditingController nameController = TextEditingController();
// //     final TextEditingController FatherNameController = TextEditingController();
// //     final TextEditingController nationalIDforMotherController = TextEditingController();
// //     final TextEditingController nationalIDforFatherController = TextEditingController();
// //     final TextEditingController NameOfProviderController = TextEditingController();
// //     final TextEditingController NameOfGuardianController = TextEditingController();
// //     final TextEditingController homePlaceController = TextEditingController();
// //     final TextEditingController mobileNumberController = TextEditingController();
// //     final TextEditingController landlinePhoneNumberController = TextEditingController();
// //
// //     String? selectedMaritalStatus;
// //     String? selectedHealthStatuOfMother;
// //     String? selectedHealthStatuOfFather;
// //     String? selectedRelationshipOfProvider;
// //     String? selectedRelationshipOfGuardian;
// //     String? selectedNumberOfChildren;
// //     String? selectedHousingStatus;
// //     String? selectedNatureHfHousing;
// //
// //     final List<String> titles = [
// //       ConstStrings.EnterInformationOfMother,
// //       ConstStrings.EnterInformationOfFather,
// //       ConstStrings.EnterInformationOfProvider,
// //       ConstStrings.EnterInformationOfGuardian,
// //       ConstStrings.EnterInformationOfFamily,
// //     ];
// //     final screenWidth = MediaQuery.of(context).size.width;
// //
// //     showDialog(
// //       context: context,
// //       builder: (context) {
// //         return MultiBlocProvider(
// //           providers: [
// //             BlocProvider(create: (context) => SearchByNameOrNumberCubit()),
// //             BlocProvider(create: (context) => CreateFamilySponsorshipRequestCubit()),
// //           ],
// //           child: Directionality(
// //             textDirection: TextDirection.rtl,
// //             child: StatefulBuilder(
// //               builder: (context, setStateDialog) {
// //                 final List<Widget> steps = [
// //                   // Step 0 - اختيار العائلة
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
// //                         style: TextStyle(color: Colors.grey[600]),
// //                       ),
// //                       const SizedBox(height: 30),
// //                       TextFormField(
// //                         decoration: InputDecoration(
// //                           hintText: 'ابحث عن الوصي...',
// //                           prefixIcon: Icon(Icons.search),
// //                           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //                         ),
// //                         onChanged: (value) {
// //                           searchQuery = value;
// //                           SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
// //                         },
// //                       ),
// //                       const SizedBox(height: 16),
// //                       BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
// //                         builder: (context, state) {
// //                           if (state is SearchByNameOrNumberLoadingState) {
// //                             return const Center(child: CircularProgressIndicator());
// //                           }
// //                           if (state is SearchByNameOrNumberErrorState) {
// //                             return Center(child: Text(state.error));
// //                           }
// //                           if (state is SearchByNameOrNumberSuccessState) {
// //                             final users = SearchByNameOrNumberCubit
// //                                 .get(context)
// //                                 .searchByNameOrNumberModel
// //                                 .users ?? [];
// //
// //                             if (users.isEmpty) {
// //                               return const Text("لا توجد نتائج");
// //                             }
// //
// //                             return Column(
// //                               children: users.map((user) {
// //                                 final isSelected = selectedFamilyId == user.id.toString();
// //
// //                                 return GestureDetector(
// //                                   onTap: () {
// //                                     setStateDialog(() {
// //                                       saveThing.user_Id = user.id;
// //                                       if (selectedFamilyId == user.id.toString()) {
// //                                         selectedFamilyId = null;
// //                                       } else {
// //                                         selectedFamilyId = user.id.toString();
// //                                       }
// //                                       showFamilySelectionError = false;
// //                                     });
// //                                   },
// //                                   child: Card(
// //                                     color: isSelected ? Colors.orange[100] : Colors.white,
// //                                     elevation: 3,
// //                                     shape: RoundedRectangleBorder(
// //                                       borderRadius: BorderRadius.circular(10),
// //                                       side: BorderSide(
// //                                         color: isSelected ? ConstColors.orange : Colors.grey[300]!,
// //                                         width: 1,
// //                                       ),
// //                                     ),
// //                                     child: ListTile(
// //                                       leading: CircleAvatar(
// //                                         backgroundColor: isSelected ? ConstColors.orange : Colors.grey[300],
// //                                         child: isSelected
// //                                             ? const Icon(Icons.check, color: Colors.white)
// //                                             : const Icon(Icons.person, color: Colors.white),
// //                                       ),
// //                                       title: Text(
// //                                         user.FullName,
// //                                         style: const TextStyle(fontWeight: FontWeight.bold),
// //                                       ),
// //                                       subtitle: Text("رقم الموبايل: ${user.PhoneNumber}"),
// //                                     ),
// //                                   ),
// //                                 );
// //                               }).toList(),
// //                             );
// //                           }
// //                           return const SizedBox();
// //                         },
// //                       ),
// //                       if (showFamilySelectionError)
// //                         const Padding(
// //                           padding: EdgeInsets.only(top: 8),
// //                           child: Text(
// //                             "يرجى اختيار الوصي للمتابعة",
// //                             style: TextStyle(color: Colors.red),
// //                           ),
// //                         ),
// //                     ],
// //                   ),
// //
// //                   // Step 1 - الأم
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         "يرجى إدخال معلومات الأم .",
// //                         style: TextStyle(color: Colors.grey[600]),
// //                       ),
// //                       const SizedBox(height: 30),
// //                       yesNoSelectorFormField(
// //                         label: ConstStrings.IsMotherGuardian + "؟",
// //                         selectedValue: selectedAnswerForMotherGuardian,
// //                         onChanged: (val) {
// //                           setStateDialog(() {
// //                             selectedAnswerForMotherGuardian = val;
// //                             showGuardianStep = val != "نعم";
// //                             if (val == "نعم") showFatherName = true;
// //                           });
// //                         },
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                       ),
// //                       if (showGuardianStep)
// //                         inputFormFieldWithIcon(
// //                           label: ConstStrings.MotherName,
// //                           controller: nameController,
// //                           icon: Icons.person,
// //                           hint: "أدخل اسم الأم",
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //                         ),
// //                       infoDropdownFormField(
// //                         label: ConstStrings.MaritalStatus,
// //                         options: ["متزوجة طبيعي", "مطلقة", "أرملة"],
// //                         selectedValue: selectedMaritalStatus,
// //                         onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
// //                           return null;
// //                         },
// //                       ),
// //                       infoDropdownFormField(
// //                         label: ConstStrings.healthStatuOfMother,
// //                         options: ["بحالة صحية جيدة", "سليم", "متوفي"],
// //                         selectedValue: selectedHealthStatuOfMother,
// //                         onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //                           return null;
// //                         },
// //                       ),
// //                       inputFormFieldWithIcon(
// //                         label: ConstStrings.NationalIDforMother,
// //                         controller: nationalIDforMotherController,
// //                         icon: Icons.numbers,
// //                         hint: "أدخل الرقم الوطني",
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //                       ),
// //                       yesNoSelectorFormField(
// //                         label: ConstStrings.IsMotherProvider + "؟",
// //                         selectedValue: selectedAnswerForMotherProvider,
// //                         onChanged: (val) {
// //                           setStateDialog(() {
// //                             selectedAnswerForMotherProvider = val;
// //                             showProviderStep = val != "نعم";
// //                           });
// //                         },
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                       ),
// //                     ],
// //                   ),
// //
// //                   // Step 2 - الأب
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         "يرجى إدخال معلومات الأب .",
// //                         style: TextStyle(color: Colors.grey[600]),
// //                       ),
// //                       const SizedBox(height: 30),
// //                       if (showGuardianStep)
// //                         yesNoSelectorFormField(
// //                           label: ConstStrings.IsFatherGuardian + "؟",
// //                           selectedValue: selectedAnswerForFatherGuardian,
// //                           onChanged: (val) {
// //                             setStateDialog(() {
// //                               selectedAnswerForFatherGuardian = val;
// //                               showFatherName = val != 'نعم';
// //                             });
// //                           },
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                         ),
// //                       if (showFatherName)
// //                         inputFormFieldWithIcon(
// //                           label: ConstStrings.EnterInformationOfFather,
// //                           controller: FatherNameController,
// //                           icon: Icons.person,
// //                           hint: "أدخل اسم الأب",
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //                         ),
// //                       infoDropdownFormField(
// //                         label: ConstStrings.healthStatuOfFather,
// //                         options: ["بحالة صحية جيدة", "سليم", "متوفي"],
// //                         selectedValue: selectedHealthStatuOfFather,
// //                         onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
// //                           return null;
// //                         },
// //                       ),
// //                       inputFormFieldWithIcon(
// //                         label: ConstStrings.NationalIDforFather,
// //                         controller: nationalIDforFatherController,
// //                         icon: Icons.numbers,
// //                         hint: "أدخل الرقم الوطني",
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
// //                       ),
// //                       if (showProviderStep)
// //                         yesNoSelectorFormField(
// //                           label: ConstStrings.IsFatherProvider + "؟",
// //                           selectedValue: selectedAnswerForFatherProvider,
// //                           onChanged: (val) {
// //                             setStateDialog(() {
// //                               selectedAnswerForFatherProvider = val;
// //                             });
// //                           },
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                         ),
// //                     ],
// //                   ),
// //
// //                   // Step 3 - الوصي (إذا لم تكن الأم أو الأب)
// //                   if (showGuardianStep)
// //                     Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const SizedBox(height: 6),
// //                         Text(
// //                           "يرجى إدخال معلومات الوصي .",
// //                           style: TextStyle(color: Colors.grey[600]),
// //                         ),
// //                         const SizedBox(height: 30),
// //                         inputFormFieldWithIcon(
// //                           label: ConstStrings.EnterInformationOfGuardian,
// //                           controller: NameOfGuardianController,
// //                           icon: Icons.person,
// //                           hint: "أدخل اسم الوصي",
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //                         ),
// //                         infoDropdownFormField(
// //                           label: ConstStrings.relationshipOfGuardian,
// //                           options: [ 'الأخ', 'الأخت', 'الجد', 'الجدة',
// //                             'العم', 'العمة', 'الخال', 'الخالة', 'قريب آخر'],
// //                           selectedValue: selectedRelationshipOfGuardian,
// //                           onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
// //                           validator: (value) {
// //                             if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //                             return null;
// //                           },
// //                         ),
// //                         if (showProviderStep)
// //                           yesNoSelectorFormField(
// //                             label: 'هل الوصي هو المعيل؟',
// //                             selectedValue: selectedAnswerForGuardianProvider,
// //                             onChanged: (val) {
// //                               setStateDialog(() {
// //                                 selectedAnswerForGuardianProvider = val;
// //                               });
// //                             },
// //                             validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                           ),
// //                       ],
// //                     ),
// //
// //                   // Step 4 - المعيل (إذا لم يكن الأم أو الأب أو الوصي)
// //                   if (showProviderStep)
// //                     Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         const SizedBox(height: 6),
// //                         yesNoSelectorFormField(
// //                           label: 'هل يوجد للعائلة معيل..؟',
// //                           selectedValue: selectedAnswerProvider,
// //                           onChanged: (val) {
// //                             setStateDialog(() {
// //                               selectedAnswerProvider = val;
// //                               showProvider = val != "لا";
// //                             });
// //                           },
// //                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
// //                         ),
// //                         if (showProvider)
// //                           Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text(
// //                                 "يرجى إدخال معلومات المعيل .",
// //                                 style: TextStyle(color: Colors.grey[600]),
// //                               ),
// //                               const SizedBox(height: 30),
// //                               inputFormFieldWithIcon(
// //                                 label: ConstStrings.EnterInformationOfProvider,
// //                                 controller: NameOfProviderController,
// //                                 icon: Icons.person,
// //                                 hint: "أدخل اسم المعيل",
// //                                 validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
// //                               ),
// //                               infoDropdownFormField(
// //                                 label: ConstStrings.RelationshipOfProvider,
// //                                 options: [ 'الأخ', 'الأخت', 'الجد', 'الجدة',
// //                                   'العم', 'العمة', 'الخال', 'الخالة', 'قريب آخر'],
// //                                 selectedValue: selectedRelationshipOfProvider,
// //                                 onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
// //                                 validator: (value) {
// //                                   if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
// //                                   return null;
// //                                 },
// //                               ),
// //                             ],
// //                           ),
// //                       ],
// //                     ),
// //
// //                   // Step 5 - معلومات العائلة
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         "يرجى إدخال معلومات العائلة .",
// //                         style: TextStyle(color: Colors.grey[600]),
// //                       ),
// //                       const SizedBox(height: 30),
// //                       infoDropdownFormField(
// //                         label: 'عدد الأطفال',
// //                         options: ["1", "2", "3", "4", "5", "6", "7", "8"],
// //                         selectedValue: selectedNumberOfChildren,
// //                         onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
// //                           return null;
// //                         },
// //                       ),
// //                       inputFormFieldWithIcon(
// //                         label: ConstStrings.HousingInformation,
// //                         controller: homePlaceController,
// //                         icon: Icons.location_on,
// //                         hint: ConstStrings.PlaceOfResidence,
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
// //                       ),
// //                       infoDropdownFormField(
// //                         label: ConstStrings.HousingStatus,
// //                         options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
// //                         selectedValue: selectedHousingStatus,
// //                         onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
// //                           return null;
// //                         },
// //                       ),
// //                       infoDropdownFormField(
// //                         label: ConstStrings.NatureHfHousing,
// //                         options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
// //                         selectedValue: selectedNatureHfHousing,
// //                         onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
// //                         validator: (value) {
// //                           if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
// //                           return null;
// //                         },
// //                       ),
// //                       inputFormFieldWithIcon(
// //                         label: ConstStrings.ContactInformation,
// //                         controller: landlinePhoneNumberController,
// //                         icon: Icons.phone,
// //                         hint: ConstStrings.landlinePhoneNumber,
// //                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
// //                       ),
// //                     ],
// //                   ),
// //                 ];
// //
// //                 final isLastStep = currentStep == steps.length - 1;
// //
// //                 return BlocListener<CreateFamilySponsorshipRequestCubit, CreateFamilySponsorshipRequestState>(
// //                   listener: (context, state) {
// //                     if (state is CreateFamilySponsorshipRequestSuccessState) {
// //                       Navigator.pop(context); // إغلاق الديالوج بعد النجاح
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                           SnackBar(content: Text(state.createFamilySponsorshipRequestModel.message))
// //                       );
// //                       showTopLeftSnackbar(context, state.createFamilySponsorshipRequestModel.message);
// //
// //                     } else if (state is CreateFamilySponsorshipRequestErrorState) {
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                           SnackBar(content: Text(state.error))
// //                       );
// //                       showTopLeftSnackbar(context,isError: true, state.error);
// //
// //                     }
// //                   },
// //                   child: Dialog(
// //                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //                     backgroundColor: ConstColors.gray,
// //                     child: Container(
// //                       padding: const EdgeInsets.all(20),
// //                       width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
// //                       height: screenWidth < 800 ? 500 : 600,
// //                       child: Form(
// //                         key: formKey,
// //                         child: Column(
// //                           children: [
// //                             Text(
// //                               'إضافة طلب كفالة عائلة',
// //                               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
// //                             ),
// //                             const SizedBox(height: 8),
// //                             const Divider(thickness: 2, color: ConstColors.darkBlue),
// //                             const SizedBox(height: 20),
// //                             Expanded(child: ListView(children: [steps[currentStep]])),
// //                             const SizedBox(height: 20),
// //                             Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 ElevatedButton.icon(
// //                                   style: ElevatedButton.styleFrom(
// //                                     backgroundColor: ConstColors.orange,
// //                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //                                     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //                                   ),
// //                                   onPressed: currentStep == 0
// //                                       ? () => Navigator.pop(context)
// //                                       : () => setStateDialog(() => currentStep--),
// //                                   icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
// //                                   label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
// //                                 ),
// //                                 ElevatedButton.icon(
// //                                   style: ElevatedButton.styleFrom(
// //                                     backgroundColor: ConstColors.orange,
// //                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
// //                                     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
// //                                   ),
// //                                   onPressed: () {
// //                                     if (!formKey.currentState!.validate()) return;
// //
// //                                     // التحقق من اختيار العائلة بالخطوة الأولى
// //                                     if (currentStep == 0 && selectedFamilyId == null) {
// //                                       setStateDialog(() {
// //                                         showFamilySelectionError = true;
// //                                       });
// //                                       return;
// //                                     }
// //
// //                                     if (isLastStep) {
// //                                       // التحقق من وجود وصي
// //                                       if ((selectedAnswerForMotherGuardian != "نعم") &&
// //                                           (selectedAnswerForFatherGuardian != "نعم") &&
// //                                           NameOfGuardianController.text.isEmpty) {
// //                                         ScaffoldMessenger.of(context).showSnackBar(
// //                                             SnackBar(content: Text("يجب تحديد الوصي (الأم، الأب، أو شخص آخر)"))
// //                                         );
// //                                         return;
// //                                       }
// //
// //                                       // التحقق من وجود معيل
// //                                       if ((selectedAnswerForMotherProvider != "نعم") &&
// //                                           (selectedAnswerForFatherProvider != "نعم") &&
// //                                           (selectedAnswerForGuardianProvider != "نعم") &&
// //                                           NameOfProviderController.text.isEmpty) {
// //                                         ScaffoldMessenger.of(context).showSnackBar(
// //                                             SnackBar(content: Text("يجب تحديد المعيل (الأم، الأب، الوصي، أو شخص آخر)"))
// //                                         );
// //                                         showTopLeftSnackbar(context,isError: true, "يجب تحديد المعيل (الأم، الأب، الوصي، أو شخص آخر)");
// //
// //                                         return;
// //                                       }
// //
// //                                       // بناء مصفوفة familyMembers
// //                                       List<Map<String, dynamic>> familyMembers = [];
// // print(selectedAnswerForMotherGuardian);
// //                                       print(selectedAnswerForMotherProvider);
// //
// //                                       // إضافة الأم
// //                                       familyMembers.add({
// //                                         "Name": nameController.text,
// //                                         "NationalID": nationalIDforMotherController.text,
// //                                         "MaritalStatus": selectedMaritalStatus,
// //                                         "HealthStatus": selectedHealthStatuOfMother,
// //                                         "Trustee": selectedAnswerForMotherGuardian == "نعم",
// //                                         "Sponsor": selectedAnswerForMotherProvider == "نعم",
// //                                         "Relation": "الأم"
// //                                       });
// //
// //                                       // إضافة الأب إذا كان موجوداً ولم يكن الوصي هو الأم
// //                                       if (selectedAnswerForMotherGuardian != "نعم" && showFatherName) {
// //                                         familyMembers.add({
// //                                           "Name": FatherNameController.text,
// //                                           "NationalID": nationalIDforFatherController.text,
// //                                           "HealthStatus": selectedHealthStatuOfFather,
// //                                           "Trustee": selectedAnswerForFatherGuardian == "نعم",
// //                                           "Sponsor": selectedAnswerForFatherProvider == "نعم",
// //                                           "Relation": "الأب",
// //                                           // "CauseOfDeath":sel
// //
// //                                         });
// //                                       }
// //
// //                                       // إضافة الوصي إذا كان غير الأم أو الأب
// //                                       if (showGuardianStep && NameOfGuardianController.text.isNotEmpty) {
// //                                         familyMembers.add({
// //                                           "Name": NameOfGuardianController.text,
// //                                           "Trustee": true,
// //                                           "Sponsor": selectedAnswerForGuardianProvider == "نعم",
// //                                           "Relation": selectedRelationshipOfGuardian ?? "وصي"
// //                                         });
// //                                       }
// //
// //                                       // إضافة المعيل إذا كان غير الأم أو الأب أو الوصي
// //                                       if (showProvider && NameOfProviderController.text.isNotEmpty) {
// //                                         familyMembers.add({
// //                                           "Name": NameOfProviderController.text,
// //                                           "Trustee": false,
// //                                           "Sponsor": true,
// //                                           "Relation": selectedRelationshipOfProvider ?? "معيل"
// //                                         });
// //                                       }
// //
// //                                       // إرسال الطلب إلى API
// //                                       CreateFamilySponsorshipRequestCubit.get(context).createFamilySponsorshipRequest(
// //                                         userId: saveThing.user_Id,
// //                                         numberOfChildren: int.parse(selectedNumberOfChildren ?? "1"),
// //                                         sectorId: 2,
// //                                         landLineNumber: landlinePhoneNumberController.text,
// //                                         address: homePlaceController.text,
// //                                         housingCondition: selectedHousingStatus ?? "",
// //                                         housingType: selectedNatureHfHousing ?? "",
// //                                         familyMembers: familyMembers,
// //                                       );
// //                                     } else {
// //                                       setStateDialog(() => currentStep++);
// //                                     }
// //                                   },
// //                                   icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
// //                                   label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
// //                                 ),
// //                               ],
// //                             )
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 );
// //               },
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }
//   void showFamilyInformationWizard(BuildContext context) {
//     int currentStep = 0;
//
//     // تعريف المابلات للتحويل بين القيم المعروضة والقيم المرسلة للAPI
//     final Map<String, String> maritalStatusMap = {
//       'متزوجة': 'متزوجة طبيعي',
//       'مطلقة': 'مطلقة',
//       'أرملة': 'أرملة'
//     };
//
//     final Map<String, String> motherHealthStatusMap = {
//       'بحالة صحية جيدة': 'سليم',
//       'مريضة': 'مريضة',
//       'متوفاة': 'متوفي'
//     };
//
//     final Map<String, String> fatherHealthStatusMap = {
//       'بحالة صحية جيدة': 'سليم',
//       'مريض': 'مريض',
//       'متوفى': 'متوفي'
//     };
//
//     // متغيرات الحالة
//     String selectedAnswerForMotherGuardian = '';
//     String selectedAnswerForMotherProvider = '';
//     String selectedAnswerForFatherGuardian = '';
//     String selectedAnswerForFatherProvider = '';
//     String selectedAnswerForGuardianProvider = '';
//     String selectedAnswerProvider = '';
//
//     String? selectedFamilyId;
//     String searchQuery = '';
//
//     bool showGuardianStep = true;
//     bool showProviderStep = true;
//     bool showProvider = false;
//     bool showFatherName = true;
//     bool showFamilySelectionError = false;
//
//     // مع متغيرات الحالة
//     String? motherCauseOfDeath;
//     String? fatherCauseOfDeath;
//     final TextEditingController motherCauseOfDeathController = TextEditingController();
//     final TextEditingController fatherCauseOfDeathController = TextEditingController();
//     final formKey = GlobalKey<FormState>();
//
//     // Controllers
//     final TextEditingController nameController = TextEditingController();
//     final TextEditingController FatherNameController = TextEditingController();
//     final TextEditingController nationalIDforMotherController = TextEditingController();
//     final TextEditingController nationalIDforFatherController = TextEditingController();
//     final TextEditingController nationalIDforProviderController = TextEditingController();
//     final TextEditingController nationalIDforGuardianController = TextEditingController();
//
//     final TextEditingController NameOfProviderController = TextEditingController();
//     final TextEditingController NameOfGuardianController = TextEditingController();
//     final TextEditingController homePlaceController = TextEditingController();
//     final TextEditingController mobileNumberController = TextEditingController();
//     final TextEditingController landlinePhoneNumberController = TextEditingController();
//
//     String? selectedMaritalStatus;
//     String? selectedHealthStatuOfMother;
//     String? selectedHealthStatuOfFather;
//     String? selectedRelationshipOfProvider;
//     String? selectedRelationshipOfGuardian;
//     String? selectedNumberOfChildren;
//     String? selectedNumberOfSector;
//
//     String? selectedHousingStatus;
//     String? selectedNatureHfHousing;
//
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return MultiBlocProvider(
//           providers: [
//             BlocProvider(create: (context) => SearchByNameOrNumberCubit()),
//             BlocProvider(create: (context) => CreateFamilySponsorshipRequestCubit()),
//           ],
//           child: Directionality(
//             textDirection: TextDirection.rtl,
//             child: StatefulBuilder(
//               builder: (context, setStateDialog) {
//                 final List<Widget> steps = [
//                   // Step 0 - اختيار العائلة
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 6),
//                       Text(
//                         "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
//                         style: TextStyle(color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 30),
//                       TextFormField(
//                         decoration: InputDecoration(
//                           hintText: 'ابحث عن الوصي...',
//                           prefixIcon: Icon(Icons.search),
//                           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                         ),
//                         onChanged: (value) {
//                           searchQuery = value;
//                           SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
//                         },
//                       ),
//                       const SizedBox(height: 16),
//                       BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
//                         builder: (context, state) {
//                           if (state is SearchByNameOrNumberLoadingState) {
//                             return const Center(child: CircularProgressIndicator());
//                           }
//                           if (state is SearchByNameOrNumberErrorState) {
//                             return Center(child: Text(state.error));
//                           }
//                           if (state is SearchByNameOrNumberSuccessState) {
//                             final users = SearchByNameOrNumberCubit
//                                 .get(context)
//                                 .searchByNameOrNumberModel
//                                 .users ?? [];
//
//                             if (users.isEmpty) {
//                               return const Text("لا توجد نتائج");
//                             }
//
//                             return Column(
//                               children: users.map((user) {
//                                 final isSelected = selectedFamilyId == user.id.toString();
//
//                                 return GestureDetector(
//                                   onTap: () {
//                                     setStateDialog(() {
//                                       saveThing.user_Id = user.id;
//                                       if (selectedFamilyId == user.id.toString()) {
//                                         selectedFamilyId = null;
//                                       } else {
//                                         selectedFamilyId = user.id.toString();
//                                       }
//                                       showFamilySelectionError = false;
//                                     });
//                                   },
//                                   child: Card(
//                                     color: isSelected ? Colors.orange[100] : Colors.white,
//                                     elevation: 3,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(10),
//                                       side: BorderSide(
//                                         color: isSelected ? ConstColors.orange : Colors.grey[300]!,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     child: ListTile(
//                                       leading: CircleAvatar(
//                                         backgroundColor: isSelected ? ConstColors.orange : Colors.grey[300],
//                                         child: isSelected
//                                             ? const Icon(Icons.check, color: Colors.white)
//                                             : const Icon(Icons.person, color: Colors.white),
//                                       ),
//                                       title: Text(
//                                         user.FullName,
//                                         style: const TextStyle(fontWeight: FontWeight.bold),
//                                       ),
//                                       subtitle: Text("رقم الموبايل: ${user.PhoneNumber}"),
//                                     ),
//                                   ),
//                                 );
//                               }).toList(),
//                             );
//                           }
//                           return const SizedBox();
//                         },
//                       ),
//                       if (showFamilySelectionError)
//                         const Padding(
//                           padding: EdgeInsets.only(top: 8),
//                           child: Text(
//                             "يرجى اختيار عائلة للمتابعة",
//                             style: TextStyle(color: Colors.red),
//                           ),
//                         ),
//                     ],
//                   ),
//
//                   // Step 1 - الأم
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 6),
//                       Text(
//                         "يرجى إدخال معلومات الأم .",
//                         style: TextStyle(color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 30),
//                       yesNoSelectorFormField(
//                         label: ConstStrings.IsMotherGuardian + "؟",
//                         selectedValue: selectedAnswerForMotherGuardian,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             selectedAnswerForMotherGuardian = val;
//                             showGuardianStep = val != "نعم";
//                             if (val == "نعم") showFatherName = true;
//                           });
//                         },
//                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                       ),
//                       if (showGuardianStep)
//                         inputFormFieldWithIcon(
//                           label: ConstStrings.MotherName,
//                           controller: nameController,
//                           icon: Icons.person,
//                           hint: "أدخل اسم الأم",
//                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                         ),
//                       infoDropdownFormField(
//                         label: ConstStrings.MaritalStatus,
//                         options: maritalStatusMap.keys.toList(),
//                         selectedValue: selectedMaritalStatus,
//                         onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
//                           return null;
//                         },
//                       ),
//                       // infoDropdownFormField(
//                       //   label: ConstStrings.healthStatuOfMother,
//                       //   options: motherHealthStatusMap.keys.toList(),
//                       //   selectedValue: selectedHealthStatuOfMother,
//                       //   onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
//                       //   validator: (value) {
//                       //     if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                       //     return null;
//                       //   },
//                       // ),
//                       infoDropdownFormField(
//                         label: ConstStrings.healthStatuOfMother,
//                         options: motherHealthStatusMap.keys.toList(),
//                         selectedValue: selectedHealthStatuOfMother,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             selectedHealthStatuOfMother = val;
//                             // إعادة تعيين سبب الوفاة عند تغيير الحالة
//                             if (val != "متوفاة") {
//                               motherCauseOfDeathController.text = "";
//                             }
//                           });
//                         },
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                           return null;
//                         },
//                       ),
// // حقل سبب الوفاة (يظهر فقط إذا كانت الحالة الصحية "متوفاة")
//                       if (selectedHealthStatuOfMother == "متوفاة")
//                         inputFormFieldWithIcon(
//                           label: "سبب الوفاة",
//                           controller: motherCauseOfDeathController,
//                           icon: Icons.help_outline,
//                           hint: "أدخل سبب الوفاة",
//                           validator: (val) {
//                             if (selectedHealthStatuOfMother == "متوفاة" && (val == null || val.isEmpty)) {
//                               return "يرجى إدخال سبب الوفاة";
//                             }
//                             return null;
//                           },
//                         ),
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.NationalIDforMother,
//                         controller: nationalIDforMotherController,
//                         icon: Icons.numbers,
//                         hint: "أدخل الرقم الوطني",
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                       ),
//                       yesNoSelectorFormField(
//                         label: ConstStrings.IsMotherProvider + "؟",
//                         selectedValue: selectedAnswerForMotherProvider,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             selectedAnswerForMotherProvider = val;
//                             showProviderStep = val != "نعم";
//                           });
//                         },
//                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                       ),
//                     ],
//                   ),
//
//                   // Step 2 - الأب
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 6),
//                       Text(
//                         "يرجى إدخال معلومات الأب .",
//                         style: TextStyle(color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 30),
//                       if (showGuardianStep)
//                         yesNoSelectorFormField(
//                           label: ConstStrings.IsFatherGuardian + "؟",
//                           selectedValue: selectedAnswerForFatherGuardian,
//                           onChanged: (val) {
//                             setStateDialog(() {
//                               selectedAnswerForFatherGuardian = val;
//                               showFatherName = val != 'نعم';
//                             });
//                           },
//                           validator: (val) {
//                             if (selectedAnswerForMotherGuardian != "نعم" && (val == null || val.isEmpty)) {
//                               return "يرجى اختيار نعم أو لا";
//                             }
//                             return null;
//                           },
//                         ),
//                       // if (showFatherName)
//                         inputFormFieldWithIcon(
//                           label: ConstStrings.EnterInformationOfFather,
//                           controller: FatherNameController,
//                           icon: Icons.person,
//                           hint: "أدخل اسم الأب",
//                           validator: (val) {
//                             if (showFatherName && (val == null || val.isEmpty)) {
//                               return "يرجى إدخال اسم الأب";
//                             }
//                             return null;
//                           },
//                         ),
//                       // infoDropdownFormField(
//                       //   label: ConstStrings.healthStatuOfFather,
//                       //   options: fatherHealthStatusMap.keys.toList(),
//                       //   selectedValue: selectedHealthStatuOfFather,
//                       //   onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
//                       //   validator: (value) {
//                       //     if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                       //     return null;
//                       //   },
//                       // ),
//                       infoDropdownFormField(
//                         label: ConstStrings.healthStatuOfFather,
//                         options: fatherHealthStatusMap.keys.toList(),
//                         selectedValue: selectedHealthStatuOfFather,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             selectedHealthStatuOfFather = val;
//                             // إعادة تعيين سبب الوفاة عند تغيير الحالة
//                             if (val != "متوفى") {
//                               fatherCauseOfDeathController.text = "";
//                             }
//                           });
//                         },
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                           return null;
//                         },
//                       ),
// // حقل سبب الوفاة (يظهر فقط إذا كانت الحالة الصحية "متوفى")
//                       if (selectedHealthStatuOfFather == "متوفى")
//                         inputFormFieldWithIcon(
//                           label: "سبب الوفاة",
//                           controller: fatherCauseOfDeathController,
//                           icon: Icons.help_outline,
//                           hint: "أدخل سبب الوفاة",
//                           validator: (val) {
//                             if (selectedHealthStatuOfFather == "متوفى" && (val == null || val.isEmpty)) {
//                               return "يرجى إدخال سبب الوفاة";
//                             }
//                             return null;
//                           },
//                         ),
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.NationalIDforFather,
//                         controller: nationalIDforFatherController,
//                         icon: Icons.numbers,
//                         hint: "أدخل الرقم الوطني",
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                       ),
//                       if (showProviderStep)
//                         yesNoSelectorFormField(
//                           label: ConstStrings.IsFatherProvider + "؟",
//                           selectedValue: selectedAnswerForFatherProvider,
//                           onChanged: (val) {
//                             setStateDialog(() {
//                               selectedAnswerForFatherProvider = val;
//                             });
//                           },
//                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                         ),
//                     ],
//                   ),
//
//                   // Step 3 - الوصي (إذا لم تكن الأم أو الأب)
//                   if (showGuardianStep)
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 6),
//                         Text(
//                           "يرجى إدخال معلومات الوصي .",
//                           style: TextStyle(color: Colors.grey[600]),
//                         ),
//                         const SizedBox(height: 30),
//                         inputFormFieldWithIcon(
//                           label: ConstStrings.EnterInformationOfGuardian,
//                           controller: NameOfGuardianController,
//                           icon: Icons.person,
//                           hint: "أدخل اسم الوصي",
//                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                         ),
//                         infoDropdownFormField(
//                           label: ConstStrings.relationshipOfGuardian,
//                           options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
//                           selectedValue: selectedRelationshipOfGuardian,
//                           onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
//                           validator: (value) {
//                             if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
//                             return null;
//                           },
//                         ),
//                         inputFormFieldWithIcon(
//                           label: " الرقم الوطني للوصي",
//                           controller: nationalIDforGuardianController,
//                           icon: Icons.numbers,
//                           hint: "أدخل الرقم الوطني",
//                           validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                         ),
//                         if (showProviderStep)
//                           yesNoSelectorFormField(
//                             label: 'هل الوصي هو المعيل؟',
//                             selectedValue: selectedAnswerForGuardianProvider,
//                             onChanged: (val) {
//                               setStateDialog(() {
//                                 selectedAnswerForGuardianProvider = val;
//                               });
//                             },
//                             validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                           ),
//                       ],
//                     ),
//
//                   // Step 4 - المعيل (إذا لم يكن الأم أو الأب أو الوصي)
//                   if (showProviderStep)
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 6),
//                         yesNoSelectorFormField(
//                           label: 'هل يوجد للعائلة معيل..؟',
//                           selectedValue: selectedAnswerProvider,
//                           onChanged: (val) {
//                             setStateDialog(() {
//                               selectedAnswerProvider = val;
//                               showProvider = val != "لا";
//                             });
//                           },
//                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                         ),
//                         if (showProvider)
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "يرجى إدخال معلومات المعيل .",
//                                 style: TextStyle(color: Colors.grey[600]),
//                               ),
//                               const SizedBox(height: 30),
//                               inputFormFieldWithIcon(
//                                 label: ConstStrings.EnterInformationOfProvider,
//                                 controller: NameOfProviderController,
//                                 icon: Icons.person,
//                                 hint: "أدخل اسم المعيل",
//                                 validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                               ),
//                               infoDropdownFormField(
//                                 label: ConstStrings.RelationshipOfProvider,
//                                 options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
//                                 selectedValue: selectedRelationshipOfProvider,
//                                 onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
//                                   return null;
//                                 },
//                               ),
//                               inputFormFieldWithIcon(
//                                 label: " الرقم الوطني للمعيل",
//                                 controller: nationalIDforProviderController,
//                                 icon: Icons.numbers,
//                                 hint: "أدخل الرقم الوطني",
//                                 validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                               ),
//                             ],
//                           ),
//                       ],
//                     ),
//
//                   // Step 5 - معلومات العائلة
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 6),
//                       Text(
//                         "يرجى إدخال معلومات العائلة .",
//                         style: TextStyle(color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 30),
//                       infoDropdownFormField(
//                         label: 'عدد الأطفال',
//                         options: ["1", "2", "3", "4", "5", "6", "7", "8"],
//                         selectedValue: selectedNumberOfChildren,
//                         onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
//                           return null;
//                         },
//                       ),
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.HousingInformation,
//                         controller: homePlaceController,
//                         icon: Icons.location_on,
//                         hint: ConstStrings.PlaceOfResidence,
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
//                       ),
//                       infoDropdownFormField(
//                         label: 'القطاع',
//                         options: ["1", "2", "3", "4", "5", "6", "7", "8","9","10",
//                           "11", "12", "13", "14", "15", "16", "17", "18","19","20","21", "22", "23", "24", "25",
//                           "26", "27", "28","29","30","31", "32", "33", "34", "35", "36", "37"],
//                         selectedValue: selectedNumberOfSector,
//                         onChanged: (val) => setStateDialog(() => selectedNumberOfSector = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار رقم القطاع';
//                           return null;
//                         },
//                       ),
//                       infoDropdownFormField(
//                         label: ConstStrings.HousingStatus,
//                         options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
//                         selectedValue: selectedHousingStatus,
//                         onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
//                           return null;
//                         },
//                       ),
//                       infoDropdownFormField(
//                         label: ConstStrings.NatureHfHousing,
//                         options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
//                         selectedValue: selectedNatureHfHousing,
//                         onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
//                           return null;
//                         },
//                       ),
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.ContactInformation,
//                         controller: landlinePhoneNumberController,
//                         icon: Icons.phone,
//                         hint: ConstStrings.landlinePhoneNumber,
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
//                       ),
//                     ],
//                   ),
//                 ];
//
//                 final isLastStep = currentStep == steps.length - 1;
//
//                 return BlocListener<CreateFamilySponsorshipRequestCubit, CreateFamilySponsorshipRequestState>(
//                   listener: (context, state) {
//                     if (state is CreateFamilySponsorshipRequestSuccessState) {
//                       Navigator.pop(context);
//                       // ScaffoldMessenger.of(context).showSnackBar(
//                       //     SnackBar(content: Text(state.createFamilySponsorshipRequestModel.message))
//                       // );
//                       showTopLeftSnackbar(context, state.createFamilySponsorshipRequestModel.message);
//                     } else if (state is CreateFamilySponsorshipRequestErrorState) {
//                       // ScaffoldMessenger.of(context).showSnackBar(
//                       //     SnackBar(content: Text(state.error))
//                       // );
//                       showTopLeftSnackbar(context,isError: true, state.error);
//                     }
//                   },
//                   child: Dialog(
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                     backgroundColor: ConstColors.gray,
//                     child: Container(
//                       padding: const EdgeInsets.all(20),
//                       width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
//                       height: screenWidth < 800 ? 500 : 600,
//                       child: Form(
//                         key: formKey,
//                         child: Column(
//                           children: [
//                             Text(
//                               'إضافة طلب كفالة عائلة',
//                               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
//                             ),
//                             const SizedBox(height: 8),
//                             const Divider(thickness: 2, color: ConstColors.darkBlue),
//                             const SizedBox(height: 20),
//                             Expanded(child: ListView(children: [steps[currentStep]])),
//                             const SizedBox(height: 20),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 ElevatedButton.icon(
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: ConstColors.orange,
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                                     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                                   ),
//                                   onPressed: currentStep == 0
//                                       ? () => Navigator.pop(context)
//                                       : () => setStateDialog(() => currentStep--),
//                                   icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
//                                   label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
//                                 ),
//                                 ElevatedButton.icon(
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: ConstColors.orange,
//                                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                                     padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                                   ),
//                                   onPressed: () {
//                                     if (!formKey.currentState!.validate()) return;
//
//                                     if (currentStep == 0 && selectedFamilyId == null) {
//                                       setStateDialog(() => showFamilySelectionError = true);
//                                       return;
//                                     }
//
//                                     if (isLastStep) {
//                                       // بناء مصفوفة العائلة
//                                       List<Map<String, dynamic>> familyMembers = [];
//
//                                       // // 1. إضافة الأم (إجبارية)
//                                       // familyMembers.add({
//                                       //   "Relation": "الأم",
//                                       //   "Name": nameController.text,
//                                       //   "NationalID": nationalIDforMotherController.text,
//                                       //   "MaritalStatus": maritalStatusMap[selectedMaritalStatus] ?? selectedMaritalStatus,
//                                       //   "HealthStatus": motherHealthStatusMap[selectedHealthStatuOfMother] ?? selectedHealthStatuOfMother,
//                                       //   "Trustee": selectedAnswerForMotherGuardian == "نعم", // true/false
//                                       //   "Sponsor": selectedAnswerForMotherProvider == "نعم", // true/false
//                                       //   "CauseOfDeath": null
//                                       // });
//                                       //
//                                       // // 2. إضافة الأب (إجباري)
//                                       // familyMembers.add({
//                                       //   "Relation": "الأب",
//                                       //   "Name":FatherNameController.text,
//                                       //   "NationalID": nationalIDforFatherController.text,
//                                       //   "HealthStatus": fatherHealthStatusMap[selectedHealthStatuOfFather] ?? selectedHealthStatuOfFather,
//                                       //   "Trustee": selectedAnswerForFatherGuardian == "نعم", // true/false
//                                       //   "Sponsor": selectedAnswerForFatherProvider == "نعم", // true/false
//                                       //   "CauseOfDeath": selectedHealthStatuOfFather == "متوفى" ? "شهيد" : null,
//                                       //   "MaritalStatus": null
//                                       // });
//
//                                       // 3. إضافة الوصي الإضافي (إذا لم تكن الأم أو الأب هما الوصي)
//                                       // 1. إضافة الأم (إجبارية)
//                                       familyMembers.add({
//                                         "Relation": "الأم",
//                                         "Name": nameController.text,
//                                         "NationalID": nationalIDforMotherController.text,
//                                         "MaritalStatus": maritalStatusMap[selectedMaritalStatus] ?? selectedMaritalStatus,
//                                         "HealthStatus": motherHealthStatusMap[selectedHealthStatuOfMother] ?? selectedHealthStatuOfMother,
//                                         "Trustee": selectedAnswerForMotherGuardian == "نعم",
//                                         "Sponsor": selectedAnswerForMotherProvider == "نعم",
//                                         "CauseOfDeath": selectedHealthStatuOfMother == "متوفاة" ? motherCauseOfDeathController.text : null
//                                       });
//
// // 2. إضافة الأب (إجباري)
//                                       familyMembers.add({
//                                         "Relation": "الأب",
//                                         "Name": FatherNameController.text,
//                                         "NationalID": nationalIDforFatherController.text,
//                                         "HealthStatus": fatherHealthStatusMap[selectedHealthStatuOfFather] ?? selectedHealthStatuOfFather,
//                                         "Trustee": selectedAnswerForFatherGuardian == "نعم",
//                                         "Sponsor": selectedAnswerForFatherProvider == "نعم",
//                                         "CauseOfDeath": selectedHealthStatuOfFather == "متوفى" ? fatherCauseOfDeathController.text : null,
//                                         "MaritalStatus": null
//                                       });
//                                       if (showGuardianStep &&
//                                           NameOfGuardianController.text.isNotEmpty &&
//                                           selectedAnswerForMotherGuardian != "نعم" &&
//                                           selectedAnswerForFatherGuardian != "نعم") {
//                                         familyMembers.add({
//                                           "Relation": selectedRelationshipOfGuardian ?? "العم",
//                                           "Name": NameOfGuardianController.text,
//                                           "NationalID": nationalIDforGuardianController.text,
//                                           "Trustee": true, // هنا دائماً true لأنه الوصي الإضافي
//                                           "Sponsor": selectedAnswerForGuardianProvider == "نعم", // true/false
//                                           "HealthStatus": null,
//                                           "MaritalStatus": null,
//                                           "CauseOfDeath": null
//                                         });
//                                       }
//
//                                       // 4. إضافة المعيل الإضافي (إذا لم تكن الأم أو الأب أو الوصي هم المعيل)
//                                       if (showProvider &&
//                                           NameOfProviderController.text.isNotEmpty &&
//                                           selectedAnswerForMotherProvider != "نعم" &&
//                                           selectedAnswerForFatherProvider != "نعم" &&
//                                           selectedAnswerForGuardianProvider != "نعم") {
//                                         familyMembers.add({
//                                           "Relation": selectedRelationshipOfProvider ?? "الخال",
//                                           "Name": NameOfProviderController.text,
//                                           "NationalID": nationalIDforProviderController.text,
//                                           "Trustee": false,
//                                           "Sponsor": true, // هنا دائماً true لأنه المعيل الإضافي
//                                           "HealthStatus":null,
//                                           "MaritalStatus":null,
//                                           "CauseOfDeath": null
//                                         });
//                                       }
//
//                                       // التحقق من وجود وصي ومعيل
//                                       final hasTrustee = familyMembers.any((m) => m["Trustee"] == true);
//                                       final hasSponsor = familyMembers.any((m) => m["Sponsor"] == true);
//
//                                       if (!hasTrustee || !hasSponsor) {
//                                         // ScaffoldMessenger.of(context).showSnackBar(
//                                         //     SnackBar(content: Text("يجب تحديد الوصي والمعيل"))
//                                         // );
//                                         showTopLeftSnackbar(context,isError: true, "يجب تحديد الوصي والمعيل");
//                                         return;
//                                       }
//
//                                       // طباعة البيانات قبل الإرسال للتأكد منها
//                                       print("بيانات العائلة المرسلة: ${jsonEncode(familyMembers)}");
//
//                                       // إرسال البيانات
//                                       CreateFamilySponsorshipRequestCubit.get(context).createFamilySponsorshipRequest(
//                                         userId: saveThing.user_Id,
//                                         numberOfChildren: int.parse(selectedNumberOfChildren!),
//                                         sectorId: int.parse(selectedNumberOfSector!),
//                                         landLineNumber: landlinePhoneNumberController.text,
//                                         address: homePlaceController.text,
//                                         housingCondition: selectedHousingStatus ?? "جيد",
//                                         housingType: selectedNatureHfHousing ?? "ملك",
//                                         familyMembers: familyMembers,
//                                       );
//                                     } else {
//                                       setStateDialog(() => currentStep++);
//                                     }
//                                   },
//                                   icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
//                                   label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         );
//       },
//     )..then((_){
//     motherCauseOfDeathController.dispose();
//     fatherCauseOfDeathController.dispose();
//     });
//   }
  void showFamilyInformationWizard(BuildContext context) {
    int currentStep = 0;

    // تعريف المابلات للتحويل بين القيم المعروضة والقيم المرسلة للAPI
    final Map<String, String> maritalStatusMap = {
      'متزوجة': 'متزوجة طبيعي',
      'مطلقة': 'مطلقة',
      'أرملة': 'أرملة'
    };

    final Map<String, String> motherHealthStatusMap = {
      'بحالة صحية جيدة': 'سليم',
      'مريضة': 'مريضة',
      'متوفاة': 'متوفي'
    };

    final Map<String, String> fatherHealthStatusMap = {
      'بحالة صحية جيدة': 'سليم',
      'مريض': 'مريض',
      'متوفى': 'متوفي'
    };

    // متغيرات الحالة
    String selectedAnswerForMotherGuardian = '';
    String selectedAnswerForMotherProvider = '';
    String selectedAnswerForFatherGuardian = '';
    String selectedAnswerForFatherProvider = '';
    String selectedAnswerForGuardianProvider = '';
    String selectedAnswerProvider = '';

    String? selectedFamilyId;
    String searchQuery = '';

    // متغيرات التحكم بعرض الأسئلة والأقسام
    bool showFatherGuardianQuestion = true;
    bool showFatherProviderQuestion = true;
    bool showGuardianStep = true;
    bool showProviderStep = true;
    bool showProvider = false;
    bool showFatherName = true;
    bool showFamilySelectionError = false;

    // متغيرات سبب الوفاة
    String? motherCauseOfDeath;
    String? fatherCauseOfDeath;
    final TextEditingController motherCauseOfDeathController = TextEditingController();
    final TextEditingController fatherCauseOfDeathController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    // Controllers
    final TextEditingController nameController = TextEditingController();
    final TextEditingController FatherNameController = TextEditingController();
    final TextEditingController nationalIDforMotherController = TextEditingController();
    final TextEditingController nationalIDforFatherController = TextEditingController();
    final TextEditingController nationalIDforProviderController = TextEditingController();
    final TextEditingController nationalIDforGuardianController = TextEditingController();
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
    String? selectedNumberOfSector;
    String? selectedHousingStatus;
    String? selectedNatureHfHousing;

    final screenWidth = MediaQuery.of(context).size.width;
// دالة للتحقق من أن الرقم الوطني يتكون من 11 رقمًا
    String? validateNationalID(String? value) {
      if (value == null || value.isEmpty) {
        return 'يرجى إدخال الرقم الوطني';
      }
      if (value.length != 11) {
        return 'يجب أن يتكون الرقم الوطني من 11 رقمًا';
      }
      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
        return 'يجب أن يحتوي الرقم الوطني على أرقام فقط';
      }
      return null;
    }

// دالة للتحقق من أن رقم الهاتف يتكون من 10 أرقام
    String? validatePhoneNumber(String? value) {
      if (value == null || value.isEmpty) {
        return 'يرجى إدخال رقم الهاتف';
      }
      if (value.length != 10) {
        return 'يجب أن يتكون رقم الهاتف من 10 أرقام';
      }
      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
        return 'يجب أن يحتوي رقم الهاتف على أرقام فقط';
      }
      return null;
    }
    showDialog(
      context: context,
      builder: (context) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => SearchByNameOrNumberCubit()),
            BlocProvider(create: (context) => CreateFamilySponsorshipRequestCubit()),
          ],
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: StatefulBuilder(
              builder: (context, setStateDialog) {
                final List<Widget> steps = [
                  // Step 0 - اختيار العائلة
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      TextFormField(
                        decoration: InputDecoration(
                          hintText: 'ابحث عن الوصي...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onChanged: (value) {
                          searchQuery = value;
                          SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
                        },
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
                        builder: (context, state) {
                          if (state is SearchByNameOrNumberLoadingState) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          if (state is SearchByNameOrNumberErrorState) {
                            return Center(child: Text(state.error));
                          }
                          if (state is SearchByNameOrNumberSuccessState) {
                            final users = SearchByNameOrNumberCubit
                                .get(context)
                                .searchByNameOrNumberModel
                                .users ?? [];

                            if (users.isEmpty) {
                              return const Text("لا توجد نتائج");
                            }

                            return Column(
                              children: users.map((user) {
                                final isSelected = selectedFamilyId == user.id.toString();

                                return GestureDetector(
                                  onTap: () {
                                    setStateDialog(() {
                                      saveThing.user_Id = user.id;
                                      if (selectedFamilyId == user.id.toString()) {
                                        selectedFamilyId = null;
                                      } else {
                                        selectedFamilyId = user.id.toString();
                                      }
                                      showFamilySelectionError = false;
                                    });
                                  },
                                  child: Card(
                                    color: isSelected ? Colors.orange[100] : Colors.white,
                                    elevation: 3,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: BorderSide(
                                        color: isSelected ? ConstColors.orange : Colors.grey[300]!,
                                        width: 1,
                                      ),
                                    ),
                                    child: ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: isSelected ? ConstColors.orange : Colors.grey[300],
                                        child: isSelected
                                            ? const Icon(Icons.check, color: Colors.white)
                                            : const Icon(Icons.person, color: Colors.white),
                                      ),
                                      title: Text(
                                        user.FirstName+user.FatherName+user.LastName,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      subtitle: Text("رقم الموبايل: ${user.PhoneNumber}"),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                      if (showFamilySelectionError)
                        const Padding(
                          padding: EdgeInsets.only(top: 8),
                          child: Text(
                            "يرجى اختيار عائلة للمتابعة",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  ),

                  // Step 1 - الأم
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات الأم .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      yesNoSelectorFormField(
                        label: ConstStrings.IsMotherGuardian + "؟",
                        selectedValue: selectedAnswerForMotherGuardian,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForMotherGuardian = val;
                            showFatherGuardianQuestion = val != "نعم";
                            showGuardianStep = val != "نعم";
                            if (val == "نعم") {
                              showFatherName = true;
                              selectedAnswerForFatherGuardian = "";
                            }
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                      if (showGuardianStep)
                        inputFormFieldWithIcon(
                          label: ConstStrings.MotherName,
                          controller: nameController,
                          icon: Icons.person,
                          hint: "أدخل اسم الأم",
                          validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
                        ),
                      infoDropdownFormField(
                        label: ConstStrings.MaritalStatus,
                        options: maritalStatusMap.keys.toList(),
                        selectedValue: selectedMaritalStatus,
                        onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
                          return null;
                        },
                      ),
                      infoDropdownFormField(
                        label: ConstStrings.healthStatuOfMother,
                        options: motherHealthStatusMap.keys.toList(),
                        selectedValue: selectedHealthStatuOfMother,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedHealthStatuOfMother = val;
                            if (val != "متوفاة") {
                              motherCauseOfDeathController.text = "";
                            }
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                          return null;
                        },
                      ),
                      if (selectedHealthStatuOfMother == "متوفاة")
                        inputFormFieldWithIcon(
                          label: "سبب الوفاة",
                          controller: motherCauseOfDeathController,
                          icon: Icons.help_outline,
                          hint: "أدخل سبب الوفاة",
                          validator: (val) {
                            if (selectedHealthStatuOfMother == "متوفاة" && (val == null || val.isEmpty)) {
                              return "يرجى إدخال سبب الوفاة";
                            }
                            return null;
                          },
                        ),
                      inputFormFieldWithIcon(
                        label: ConstStrings.NationalIDforMother,
                        controller: nationalIDforMotherController,
                        icon: Icons.numbers,
                        hint: "أدخل الرقم الوطني",
                        validator: validateNationalID,
                      ),
                      yesNoSelectorFormField(
                        label: ConstStrings.IsMotherProvider + "؟",
                        selectedValue: selectedAnswerForMotherProvider,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedAnswerForMotherProvider = val;
                            showFatherProviderQuestion = val != "نعم";
                            showProviderStep = val != "نعم";
                            if (val == "نعم") {
                              selectedAnswerForFatherProvider = "";
                            }
                          });
                        },
                        validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                      ),
                    ],
                  ),

                  // Step 2 - الأب
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى إدخال معلومات الأب .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 30),
                      if (showFatherGuardianQuestion)
                        yesNoSelectorFormField(
                          label: ConstStrings.IsFatherGuardian + "؟",
                          selectedValue: selectedAnswerForFatherGuardian,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerForFatherGuardian = val;
                              showFatherName = val != 'نعم';
                              showGuardianStep = val != 'نعم';
                            });
                          },
                          validator: (val) {
                            if (showFatherGuardianQuestion && (val == null || val.isEmpty)) {
                              return "يرجى اختيار نعم أو لا";
                            }
                            return null;
                          },
                        ),
                      if (showFatherName)
                        inputFormFieldWithIcon(
                          label: ConstStrings.EnterInformationOfFather,
                          controller: FatherNameController,
                          icon: Icons.person,
                          hint: "أدخل اسم الأب",
                          validator: (val) {
                            if (showFatherName && (val == null || val.isEmpty)) {
                              return "يرجى إدخال اسم الأب";
                            }
                            return null;
                          },
                        ),
                      infoDropdownFormField(
                        label: ConstStrings.healthStatuOfFather,
                        options: fatherHealthStatusMap.keys.toList(),
                        selectedValue: selectedHealthStatuOfFather,
                        onChanged: (val) {
                          setStateDialog(() {
                            selectedHealthStatuOfFather = val;
                            if (val != "متوفى") {
                              fatherCauseOfDeathController.text = "";
                            }
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
                          return null;
                        },
                      ),
                      if (selectedHealthStatuOfFather == "متوفى")
                        inputFormFieldWithIcon(
                          label: "سبب الوفاة",
                          controller: fatherCauseOfDeathController,
                          icon: Icons.help_outline,
                          hint: "أدخل سبب الوفاة",
                          validator: (val) {
                            if (selectedHealthStatuOfFather == "متوفى" && (val == null || val.isEmpty)) {
                              return "يرجى إدخال سبب الوفاة";
                            }
                            return null;
                          },
                        ),
                      inputFormFieldWithIcon(
                        label: ConstStrings.NationalIDforFather,
                        controller: nationalIDforFatherController,
                        icon: Icons.numbers,
                        hint: "أدخل الرقم الوطني",
                        validator: validateNationalID,
                      ),
                      if (showFatherProviderQuestion && showProviderStep)
                        yesNoSelectorFormField(
                          label: ConstStrings.IsFatherProvider + "؟",
                          selectedValue: selectedAnswerForFatherProvider,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerForFatherProvider = val;
                              showProviderStep = val != "نعم";
                            });
                          },
                          validator: (val) {
                            if (showFatherProviderQuestion && (val == null || val.isEmpty)) {
                              return "يرجى اختيار نعم أو لا";
                            }
                            return null;
                          },
                        ),
                    ],
                  ),

                  // Step 3 - الوصي (إذا لم تكن الأم أو الأب هما الوصي)
                  if (showGuardianStep &&
                      (selectedAnswerForMotherGuardian != "نعم" ||
                          selectedAnswerForFatherGuardian != "نعم"))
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
                          label: ConstStrings.EnterInformationOfGuardian,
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
                        inputFormFieldWithIcon(
                          label: " الرقم الوطني للوصي",
                          controller: nationalIDforGuardianController,
                          icon: Icons.numbers,
                          hint: "أدخل الرقم الوطني",
                          validator: validateNationalID,
                        ),
                        if (showProviderStep)
                          yesNoSelectorFormField(
                            label: 'هل الوصي هو المعيل؟',
                            selectedValue: selectedAnswerForGuardianProvider,
                            onChanged: (val) {
                              setStateDialog(() {
                                selectedAnswerForGuardianProvider = val;
                              });
                            },
                            validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                          ),
                      ],
                    ),

                  // Step 4 - المعيل (إذا لم يكن الأم أو الأب أو الوصي هم المعيل)
                  if (showProviderStep &&
                      (selectedAnswerForMotherProvider != "نعم" ||
                          selectedAnswerForFatherProvider != "نعم" ||
                          selectedAnswerForGuardianProvider != "نعم"))
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        yesNoSelectorFormField(
                          label: 'هل يوجد للعائلة معيل..؟',
                          selectedValue: selectedAnswerProvider,
                          onChanged: (val) {
                            setStateDialog(() {
                              selectedAnswerProvider = val;
                              showProvider = val != "لا";
                            });
                          },
                          validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
                        ),
                        if (showProvider)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                              inputFormFieldWithIcon(
                                label: " الرقم الوطني للمعيل",
                                controller: nationalIDforProviderController,
                                icon: Icons.numbers,
                                hint: "أدخل الرقم الوطني",
                                validator: validateNationalID,
                              ),
                            ],
                          ),
                      ],
                    ),

                  // Step 5 - معلومات العائلة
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
                        label: 'عدد الأطفال',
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
                        label: 'القطاع',
                        options: ["1", "2", "3", "4", "5", "6", "7", "8","9","10",
                          "11", "12", "13", "14", "15", "16", "17", "18","19","20","21", "22", "23", "24", "25",
                          "26", "27", "28","29","30","31", "32", "33", "34", "35", "36", "37"],
                        selectedValue: selectedNumberOfSector,
                        onChanged: (val) => setStateDialog(() => selectedNumberOfSector = val),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى اختيار رقم القطاع';
                          return null;
                        },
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
                        controller: landlinePhoneNumberController,
                        icon: Icons.phone,
                        hint: ConstStrings.landlinePhoneNumber,
                        validator: validatePhoneNumber,
                      ),
                    ],
                  ),
                ];

                final isLastStep = currentStep == steps.length - 1;

                return BlocListener<CreateFamilySponsorshipRequestCubit, CreateFamilySponsorshipRequestState>(
                  listener: (context, state) {
                    if (state is CreateFamilySponsorshipRequestSuccessState) {
                      Navigator.pop(context);
                      showTopLeftSnackbar(context, state.createFamilySponsorshipRequestModel.message);
                    } else if (state is CreateFamilySponsorshipRequestErrorState) {
                      showTopLeftSnackbar(context, isError: true, state.error);

                    }
                  },
                  child: Dialog(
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
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ConstColors.orange,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                  ),
                                  onPressed: () {
                                    if (!formKey.currentState!.validate()) return;

                                    if (currentStep == 0 && selectedFamilyId == null) {
                                      setStateDialog(() => showFamilySelectionError = true);
                                      return;
                                    }

                                    if (isLastStep) {
                                      // بناء مصفوفة العائلة
                                      List<Map<String, dynamic>> familyMembers = [];

                                      // 1. إضافة الأم (إجبارية)
                                      familyMembers.add({
                                        "Relation": "الأم",
                                        "Name": nameController.text,
                                        "NationalID": nationalIDforMotherController.text,
                                        "MaritalStatus": maritalStatusMap[selectedMaritalStatus] ?? selectedMaritalStatus,
                                        "HealthStatus": motherHealthStatusMap[selectedHealthStatuOfMother] ?? selectedHealthStatuOfMother,
                                        "Trustee": selectedAnswerForMotherGuardian == "نعم",
                                        "Sponsor": selectedAnswerForMotherProvider == "نعم",
                                        "CauseOfDeath": selectedHealthStatuOfMother == "متوفاة" ? motherCauseOfDeathController.text : null
                                      });

                                      // 2. إضافة الأب (إجباري)
                                      familyMembers.add({
                                        "Relation": "الأب",
                                        "Name": FatherNameController.text,
                                        "NationalID": nationalIDforFatherController.text,
                                        "HealthStatus": fatherHealthStatusMap[selectedHealthStatuOfFather] ?? selectedHealthStatuOfFather,
                                        "Trustee": selectedAnswerForFatherGuardian == "نعم",
                                        "Sponsor": selectedAnswerForFatherProvider == "نعم",
                                        "CauseOfDeath": selectedHealthStatuOfFather == "متوفى" ? fatherCauseOfDeathController.text : null,
                                        "MaritalStatus": null
                                      });

                                      // 3. إضافة الوصي الإضافي (إذا لم تكن الأم أو الأب هما الوصي)
                                      if (showGuardianStep &&
                                          NameOfGuardianController.text.isNotEmpty &&
                                          selectedAnswerForMotherGuardian != "نعم" &&
                                          selectedAnswerForFatherGuardian != "نعم") {
                                        familyMembers.add({
                                          "Relation": selectedRelationshipOfGuardian ?? "العم",
                                          "Name": NameOfGuardianController.text,
                                          "NationalID": nationalIDforGuardianController.text,
                                          "Trustee": true,
                                          "Sponsor": selectedAnswerForGuardianProvider == "نعم",
                                          "HealthStatus": null,
                                          "MaritalStatus": null,
                                          "CauseOfDeath": null
                                        });
                                      }

                                      // 4. إضافة المعيل الإضافي (إذا لم تكن الأم أو الأب أو الوصي هم المعيل)
                                      if (showProvider &&
                                          NameOfProviderController.text.isNotEmpty &&
                                          selectedAnswerForMotherProvider != "نعم" &&
                                          selectedAnswerForFatherProvider != "نعم" &&
                                          selectedAnswerForGuardianProvider != "نعم") {
                                        familyMembers.add({
                                          "Relation": selectedRelationshipOfProvider ?? "الخال",
                                          "Name": NameOfProviderController.text,
                                          "NationalID": nationalIDforProviderController.text,
                                          "Trustee": false,
                                          "Sponsor": true,
                                          "HealthStatus": null,
                                          "MaritalStatus": null,
                                          "CauseOfDeath": null
                                        });
                                      }
                                      // 2. التحقق من الأرقام الوطنية المكررة قبل الإرسال
                                      final nationalIDs = familyMembers
                                          .where((member) => member['NationalID'] != null) // تجاهل الأعضاء بدون رقم وطني
                                          .map((m) => m['NationalID'].toString())
                                          .toList();

                                      final duplicates = nationalIDs
                                          .where((id) => nationalIDs.where((i) => i == id).length > 1)
                                          .toSet();

                                      if (duplicates.isNotEmpty) {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text("خطأ في البيانات"),
                                            content: Text("يوجد أرقام وطنية مكررة: ${duplicates.join(', ')}"),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(context),
                                                child: const Text("حسناً"),
                                              ),
                                            ],
                                          ),
                                        );
                                        return; // لا تتابع الإرسال
                                      }

                                      // التحقق من وجود وصي ومعيل
                                      final hasTrustee = selectedAnswerForMotherGuardian == "نعم" ||
                                          selectedAnswerForFatherGuardian == "نعم" ||
                                          NameOfGuardianController.text.isNotEmpty;

                                      final hasSponsor = selectedAnswerForMotherProvider == "نعم" ||
                                          selectedAnswerForFatherProvider == "نعم" ||
                                          selectedAnswerForGuardianProvider == "نعم" ||
                                          NameOfProviderController.text.isNotEmpty;

                                      if (!hasTrustee || !hasSponsor) {
                                        showTopLeftSnackbar(context, isError: true, "يجب تحديد الوصي والمعيل");
                                        return;
                                      }

                                      // طباعة البيانات قبل الإرسال للتأكد منها
                                      print("بيانات العائلة المرسلة: ${jsonEncode(familyMembers)}");

                                      // إرسال البيانات
                                      CreateFamilySponsorshipRequestCubit.get(context).createFamilySponsorshipRequest(

                                        userId: saveThing.user_Id,
                                        numberOfChildren: int.parse(selectedNumberOfChildren!),
                                        sectorId: int.parse(selectedNumberOfSector!),
                                        landLineNumber: landlinePhoneNumberController.text,
                                        address: homePlaceController.text,
                                        housingCondition: selectedHousingStatus ?? "جيد",
                                        housingType: selectedNatureHfHousing ?? "ملك",
                                        familyMembers: familyMembers,
                                      );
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
                  ),
                );
              },
            ),
          ),
        );
      },
    )..then((_){
      motherCauseOfDeathController.dispose();
      fatherCauseOfDeathController.dispose();
    });
  }
}
// // Column(
// //   crossAxisAlignment: CrossAxisAlignment.start,
// //   children: [
// //     const SizedBox(height: 6),
// //     Text(
// //       "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
// //       style: TextStyle(color: Colors.grey[600]),
// //     ),
// //     const SizedBox(height: 30),
// //     TextFormField(
// //       decoration: InputDecoration(
// //         hintText: 'ابحث عن العائلة...',
// //         prefixIcon: Icon(Icons.search),
// //         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //       ),
// //       onChanged: (value) {
// //         setStateDialog(() {
// //           searchQuery = value;
// //         });
// //       },
// //     ),
// //     const SizedBox(height: 16),
// //     ...families
// //         .where((f) => f['name']!.contains(searchQuery))
// //         .map((family) {
// //       final isSelected = selectedFamilyId == family['id'];
// //       return GestureDetector(
// //         onTap: () {
// //           setStateDialog(() {
// //             selectedFamilyId = family['id'];
// //             showFamilySelectionError = false;
// //           });
// //         },
// //         child: Card(
// //           color: isSelected ? Colors.orange[100] : Colors.white,
// //           elevation: 3,
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(10),
// //             side: BorderSide(
// //               color: isSelected ? ConstColors.orange : Colors.grey[300]!,
// //               width: 1,
// //             ),
// //           ),
// //           child: ListTile(
// //             leading: CircleAvatar(
// //               backgroundColor: isSelected ? ConstColors.orange : Colors.grey[300],
// //               child: isSelected
// //                   ? const Icon(Icons.check, color: Colors.white)
// //                   : const Icon(Icons.person, color: Colors.white),
// //             ),
// //             title: Text(
// //               family['name']!,
// //               style: const TextStyle(fontWeight: FontWeight.bold),
// //             ),
// //             subtitle: Text("رقم الموبايل: ${family['phone']}"),
// //           ),
// //         ),
// //       );
// //     }).toList(),
// //     if (showFamilySelectionError)
// //       const Padding(
// //         padding: EdgeInsets.only(top: 8),
// //         child: Text(
// //           "يرجى اختيار عائلة للمتابعة",
// //           style: TextStyle(color: Colors.red),
// //         ),
// //       ),
// //   ],
// // ),
// void showFamilyInformationWizard(BuildContext context) {
//   int currentStep = 0;
//
//   String selectedAnswerForMotherGuardian = '';
//   String selectedAnswerForMotherProvider = '';
//   String selectedAnswerForFatherGuardian = '';
//   String selectedAnswerForFatherProvider = '';
//   String selectedAnswerForGuardianProvider = '';
//   String selectedAnswerProvider = '';
//
//   String? selectedFamilyId;
//   String searchQuery = '';
//
//
//
//   bool showGuardianStep = true;
//   bool showProviderStep = true;
//   bool showProvider = false;
//   bool showFatherName = true;
//   bool showFamilySelectionError = false; // ضفها قبل showDialog
//
//
//
//   final formKey = GlobalKey<FormState>();
//
//   // Controllers
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController FatherNameController = TextEditingController();
//   final TextEditingController nationalIDforMotherController = TextEditingController();
//   final TextEditingController nationalIDforFatherController = TextEditingController();
//   final TextEditingController NameOfProviderController = TextEditingController();
//   final TextEditingController NameOfGuardianController = TextEditingController();
//   final TextEditingController homePlaceController = TextEditingController();
//   final TextEditingController mobileNumberController = TextEditingController();
//   final TextEditingController landlinePhoneNumberController = TextEditingController();
//
//   String? selectedMaritalStatus;
//   String? selectedHealthStatuOfMother;
//   String? selectedHealthStatuOfFather;
//   String? selectedRelationshipOfProvider;
//   String? selectedRelationshipOfGuardian;
//   String? selectedNumberOfChildren;
//   String? selectedHousingStatus;
//   String? selectedNatureHfHousing;
//
//   final List<String> titles = [
//     ConstStrings.EnterInformationOfMother,
//     ConstStrings.EnterInformationOfFather,
//     ConstStrings.EnterInformationOfProvider,
//     ConstStrings.EnterInformationOfGuardian,
//     ConstStrings.EnterInformationOfFamily,
//   ];
//   final screenWidth = MediaQuery.of(context).size.width;
//
//   showDialog(
//     context: context,
//     builder: (context) {
//       return BlocProvider(
//         create: (context) =>SearchByNameOrNumberCubit() ,
//
//         child: Directionality(
//           textDirection: TextDirection.rtl,
//           child: StatefulBuilder(
//             builder: (context, setStateDialog) {
//               final List<Widget> steps = [
//
//
//
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 6),
//                     Text(
//                       "يرجى اختيار الوصي لإكمال إضافة طلب الكفالة .",
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                     const SizedBox(height: 30),
//                     TextFormField(
//                       decoration: InputDecoration(
//                         hintText: 'ابحث عن الوصي...',
//                         prefixIcon: Icon(Icons.search),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//                       ),
//                       onChanged: (value) {
//                         searchQuery = value;
//
//                         SearchByNameOrNumberCubit.get(context).searchByNameOrNumber(query: value);
//                       },
//                     ),
//                     const SizedBox(height: 16),
//
//                     BlocBuilder<SearchByNameOrNumberCubit, SearchByNameOrNumberState>(
//                       builder: (context, state) {
//                         if (state is SearchByNameOrNumberLoadingState) {
//                           return const Center(child: CircularProgressIndicator());
//                         }
//
//                         if (state is SearchByNameOrNumberErrorState) {
//                           return Center(child: Text(state.error));
//                         }
//                         if (state is SearchByNameOrNumberSuccessState) {
//                           final users = SearchByNameOrNumberCubit
//                               .get(context)
//                               .searchByNameOrNumberModel
//                               .users ?? [];
//
//                           if (users.isEmpty) {
//                             return const Text("لا توجد نتائج");
//                           }
//
//                           return Column(
//                             children: users.map((user) {
//                               final isSelected = selectedFamilyId ==
//                                   user.id.toString();
//
//                               return GestureDetector(
//
//                                 onTap: () {
//                                   setStateDialog(() {
//                                     saveThing.user_Id=user.id;
//                                     print('${saveThing.user_Id}'+user.FullName+user.PhoneNumber);
//                                     if (selectedFamilyId == user.id.toString()) {
//                                       selectedFamilyId = null;
//                                     } else {
//                                       selectedFamilyId = user.id.toString();
//                                     }
//                                     showFamilySelectionError = false;
//                                   });
//                                 },
//
//                                 child: Card(
//                                   color: isSelected
//                                       ? Colors.orange[100]
//                                       : Colors.white,
//                                   elevation: 3,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10),
//                                     side: BorderSide(
//                                       color: isSelected
//                                           ? ConstColors.orange
//                                           : Colors.grey[300]!,
//                                       width: 1,
//                                     ),
//                                   ),
//                                   child: ListTile(
//                                     leading: CircleAvatar(
//                                       backgroundColor: isSelected
//                                           ? ConstColors.orange
//                                           : Colors.grey[300],
//                                       child: isSelected
//                                           ? const Icon(
//                                           Icons.check, color: Colors.white)
//                                           : const Icon(
//                                           Icons.person, color: Colors.white),
//                                     ),
//                                     title: Text(
//                                       user.FullName,
//                                       style: const TextStyle(
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     subtitle: Text(
//                                         "رقم الموبايل: ${user.PhoneNumber}"),
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                           );
//                         }
//                         return const SizedBox();
//                       },
//                     ),
//
//                     if (showFamilySelectionError)
//                       const Padding(
//                         padding: EdgeInsets.only(top: 8),
//                         child: Text(
//                           "يرجى اختيار عائلة للمتابعة",
//                           style: TextStyle(color: Colors.red),
//                         ),
//                       ),
//                   ],
//                 ),
//
//
//                 // ✅ Step 0 - الأم
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 6),
//                     Text(
//                       "يرجى إدخال معلومات الأم .",
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                     const SizedBox(height: 30),
//                     yesNoSelectorFormField(
//                       label: ConstStrings.IsMotherGuardian + "؟",
//                       selectedValue: selectedAnswerForMotherGuardian,
//                       onChanged: (val) {
//                         setStateDialog(() {
//                           selectedAnswerForMotherGuardian = val;
//                           showGuardianStep = val != "نعم";
//                         });
//                       },
//                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                     ),
//                     if (showGuardianStep)
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.MotherName,
//                         controller: nameController,
//                         icon: Icons.person,
//                         hint: "أدخل اسم الأم",
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                       ),
//                     infoDropdownFormField(
//                       label: ConstStrings.MaritalStatus,
//                       options: ["متزوجة", "مطلقة", "أرملة"],
//                       selectedValue: selectedMaritalStatus,
//                       onChanged: (val) => setStateDialog(() => selectedMaritalStatus = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار الحالة الاجتماعية';
//                         return null;
//                       },
//                     ),
//                     infoDropdownFormField(
//                       label: ConstStrings.healthStatuOfMother,
//                       options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
//                       selectedValue: selectedHealthStatuOfMother,
//                       onChanged: (val) => setStateDialog(() => selectedHealthStatuOfMother = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                         return null;
//                       },
//                     ),
//                     inputFormFieldWithIcon(
//                       label:ConstStrings.NationalIDforMother,
//                       controller: nationalIDforMotherController,
//                       icon: Icons.numbers,
//                       hint: "أدخل الرقم الوطني",
//                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                     ),
//
//                     yesNoSelectorFormField(
//                       label:  ConstStrings.IsMotherProvider + "؟",
//                       selectedValue: selectedAnswerForMotherProvider,
//                       onChanged: (val) {
//                         setStateDialog(() {
//                           selectedAnswerForMotherProvider = val;
//                           showProviderStep = val != "نعم";
//                         });
//                       },
//                       validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                     ),
//                   ],
//                 ),
//
//                 // ✅ Step 1 - الأب
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//
//                   children: [
//                     const SizedBox(height: 6),
//                     Text(
//                       "يرجى إدخال معلومات الأب .",
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                     const SizedBox(height: 30),
//                     if (showGuardianStep)
//                       yesNoSelectorFormField(
//                         label: ConstStrings.IsFatherGuardian + "؟",
//                         selectedValue: selectedAnswerForFatherGuardian,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             // selectedAnswerForFatherGuardian = val;
//                             // if (val == "نعم") showGuardianStep = false;
//                             selectedAnswerForFatherGuardian = val;
//                             // showGuardianStep = val != "نعم";
//                             showFatherName = val != 'نعم';
//
//                           });
//                         },
//                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                       ),
//                     if (showFatherName)
//                       inputFormFieldWithIcon(
//                         label: ConstStrings.EnterInformationOfFather,
//                         controller: FatherNameController,
//                         icon: Icons.person,
//                         hint: "أدخل اسم الأب",
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                       ),
//                     infoDropdownFormField(
//                       label:  ConstStrings.healthStatuOfFather,
//                       options: ["بحالة صحية جيدة", "مريض", "متوفى"],
//                       selectedValue: selectedHealthStatuOfFather,
//                       onChanged: (val) => setStateDialog(() => selectedHealthStatuOfFather = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار الوضع الصحي';
//                         return null;
//                       },
//                     ),
//                     inputFormFieldWithIcon(
//                       label: ConstStrings.NationalIDforFather,
//                       controller: nationalIDforFatherController,
//                       icon: Icons.numbers,
//                       hint: "أدخل الرقم الوطني",
//                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الرقم" : null,
//                     ),
//
//                     if (showProviderStep)
//                       yesNoSelectorFormField(
//                         label: ConstStrings.IsFatherProvider + "؟",
//                         selectedValue: selectedAnswerForFatherProvider,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             // selectedAnswerForFatherProvider = val;
//                             // if (val == "نعم") showProviderStep = false;
//                             selectedAnswerForFatherProvider = val;
//                             // showProviderStep = val != "نعم";
//                           });
//                         },
//                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                       ),
//                   ],
//                 ),
//                 // ✅ Step 2 - الوصي
//                 if (showGuardianStep)
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//
//                     children: [
//                       const SizedBox(height: 6),
//                       Text(
//                         "يرجى إدخال معلومات الوصي .",
//                         style: TextStyle(color: Colors.grey[600]),
//                       ),
//                       const SizedBox(height: 30),
//                       inputFormFieldWithIcon(
//                         label:  ConstStrings.EnterInformationOfGuardian,
//                         controller: NameOfGuardianController,
//                         icon: Icons.person,
//                         hint: "أدخل اسم الوصي",
//                         validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                       ),
//                       infoDropdownFormField(
//                         label: ConstStrings.relationshipOfGuardian,
//                         options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
//                         selectedValue: selectedRelationshipOfGuardian,
//                         onChanged: (val) => setStateDialog(() => selectedRelationshipOfGuardian = val),
//                         validator: (value) {
//                           if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
//                           return null;
//                         },
//                       ),
//                       if (showProviderStep)
//                         yesNoSelectorFormField(
//                           label: 'هل الوصي هو المعيل' + "؟",
//                           selectedValue: selectedAnswerForGuardianProvider,
//                           onChanged: (val) {
//                             setStateDialog(() {
//                               // selectedAnswerForFatherProvider = val;
//                               // if (val == "نعم") showProviderStep = false;
//                               selectedAnswerForGuardianProvider = val;
//                               // showProviderStep = val != "نعم";
//                             });
//                           },
//                           validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                         ),
//                     ],
//                   ),
//                 if (showProviderStep)
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//
//                     children: [
//                       const SizedBox(height: 6),
//                       yesNoSelectorFormField(
//                         label: 'هل يوجد للعائلة معيل..؟' ,
//                         selectedValue: selectedAnswerProvider,
//                         onChanged: (val) {
//                           setStateDialog(() {
//                             // selectedAnswerProvider = val;
//                             // if (val == "نعم") showProvider = false;
//                             selectedAnswerProvider = val;
//                             showProvider = val != "لا";
//                           });
//                         },
//                         validator: (val) => val == null || val.isEmpty ? "يرجى اختيار نعم أو لا" : null,
//                       ),
//                       if (showProvider)
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//
//                           children: [
//                             Text(
//                               "يرجى إدخال معلومات المعيل .",
//                               style: TextStyle(color: Colors.grey[600]),
//                             ),
//                             const SizedBox(height: 30),
//                             inputFormFieldWithIcon(
//                               label: ConstStrings.EnterInformationOfProvider,
//                               controller: NameOfProviderController,
//                               icon: Icons.person,
//                               hint: "أدخل اسم المعيل",
//                               validator: (val) => val == null || val.isEmpty ? "يرجى إدخال الاسم" : null,
//                             ),
//                             infoDropdownFormField(
//                               label: ConstStrings.RelationshipOfProvider,
//                               options: ["الجد", "الجدة", "العم", "العمة", "الخال", "الخالة"],
//                               selectedValue: selectedRelationshipOfProvider,
//                               onChanged: (val) => setStateDialog(() => selectedRelationshipOfProvider = val),
//                               validator: (value) {
//                                 if (value == null || value.isEmpty) return 'يرجى اختيار صلة القرابة';
//                                 return null;
//                               },
//                             ),
//                           ],
//                         ),
//
//
//
//                     ],
//                   ),
//
//
//
//                 // ✅ Step 4 - العائلة
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//
//                   children: [
//                     const SizedBox(height: 6),
//                     Text(
//                       "يرجى إدخال معلومات العائلة .",
//                       style: TextStyle(color: Colors.grey[600]),
//                     ),
//                     const SizedBox(height: 30),
//                     infoDropdownFormField(
//                       label:'عدد الأطفال',
//                       options: ["1", "2", "3", "4", "5", "6", "7", "8"],
//                       selectedValue: selectedNumberOfChildren,
//                       onChanged: (val) => setStateDialog(() => selectedNumberOfChildren = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار عدد الأطفال';
//                         return null;
//                       },
//                     ),
//                     inputFormFieldWithIcon(
//                       label: ConstStrings.HousingInformation,
//                       controller: homePlaceController,
//                       icon: Icons.location_on,
//                       hint: ConstStrings.PlaceOfResidence,
//                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخال العنوان" : null,
//                     ),
//                     infoDropdownFormField(
//                       label: ConstStrings.HousingStatus,
//                       options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
//                       selectedValue: selectedHousingStatus,
//                       onChanged: (val) => setStateDialog(() => selectedHousingStatus = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار حالة السكن';
//                         return null;
//                       },
//                     ),
//                     infoDropdownFormField(
//                       label: ConstStrings.NatureHfHousing,
//                       options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
//                       selectedValue: selectedNatureHfHousing,
//                       onChanged: (val) => setStateDialog(() => selectedNatureHfHousing = val),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) return 'يرجى اختيار طبيعة السكن';
//                         return null;
//                       },
//                     ),
//
//                     inputFormFieldWithIcon(
//                       label: ConstStrings.ContactInformation,
//                       controller: landlinePhoneNumberController,
//                       icon: Icons.phone,
//                       hint:ConstStrings.landlinePhoneNumber,
//                       validator: (val) => val == null || val.isEmpty ? "يرجى إدخاله" : null,
//                     ),
//                   ],
//                 ),
//               ];
//
//               final isLastStep = currentStep == steps.length - 1;
//
//               return Dialog(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 backgroundColor: ConstColors.gray,
//                 child: Container(
//                   padding: const EdgeInsets.all(20),
//                   width: screenWidth < 800 ? screenWidth * 0.8 : screenWidth * 0.5,
//                   height: screenWidth < 800 ? 500 : 600,
//                   child: Form(
//                     key: formKey,
//                     child: Column(
//                       children: [
//                         Text(
//                           'إضافة طلب كفالة عائلة',
//                           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
//                         ),
//                         const SizedBox(height: 8),
//                         const Divider(thickness: 2, color: ConstColors.darkBlue),
//                         const SizedBox(height: 20),
//                         Expanded(child: ListView(children: [steps[currentStep]])),
//                         const SizedBox(height: 20),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             ElevatedButton.icon(
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: ConstColors.orange,
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                                 padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//
//                               ),
//                               onPressed: currentStep == 0
//                                   ? () => Navigator.pop(context)
//                                   : () => setStateDialog(() => currentStep--),
//                               icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
//                               label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
//                             ),
//                             ElevatedButton.icon(
//                               style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange,
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                                 padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//
//                               ),
//                               onPressed: () {
//                                 if (!formKey.currentState!.validate()) return;
//
//                                 // تحقق من اختيار العائلة بالخطوة الأولى
//                                 if (currentStep == 0 && selectedFamilyId == null) {
//                                   setStateDialog(() {
//                                     showFamilySelectionError = true;
//                                   });
//                                   return;
//                                 }
//
//
//                                 // تنفيذ منطق الإخفاء عند الانتقال
//                                 if (currentStep == 1) {
//                                   if (selectedAnswerForMotherGuardian == "نعم") {
//                                     showGuardianStep = false;
//                                   }
//                                   if (selectedAnswerForMotherProvider == "نعم") {
//                                     showProviderStep = false;
//                                   }
//                                 }
//                                 if (currentStep == 2) {
//                                   if (selectedAnswerForFatherGuardian == "نعم") {
//                                     showGuardianStep = false;
//                                   }
//                                   if (selectedAnswerForFatherProvider == "نعم") {
//                                     showProviderStep = false;
//                                   }
//                                 }
//
//                                 if (currentStep == 3) {
//                                   if (selectedAnswerForGuardianProvider == "نعم") {
//                                     showProviderStep = false;
//                                   }
//                                 }
//
//                                 if (isLastStep) {
//                                   Navigator.pop(context);
//                                 } else {
//                                   setStateDialog(() => currentStep++);
//                                 }
//                               },
//
//                               icon: Icon(isLastStep ? Icons.check : Icons.arrow_forward_ios, color: Colors.white),
//                               label: Text(isLastStep ? "تأكيد" : "التالي", style: const TextStyle(color: Colors.white)),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       );
//     },
//   );
// }
