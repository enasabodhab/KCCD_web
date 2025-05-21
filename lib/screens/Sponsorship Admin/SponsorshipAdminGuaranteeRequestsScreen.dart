import 'package:flutter/material.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/constant/strings.dart';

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

          Row(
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
                    Navigat_To(context, SponsorshipAdminGuaranteeRequestsFamilyInformationScreen());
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

// void motherDialog(){
//     return  showCustomDialog(
//         context: context,
//         title: ConstStrings.EnterInformationOfMother,
//         contentBuilder: (setStateDialog)=> [
//           inputFormFieldWithIcon(
//             label: ConstStrings.MotherName,
//             controller: nameController,
//             icon: Icons.person,
//             hint: ConstStrings.MotherName,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الاسم";
//               }
//               return null;
//             },
//           ),
//           infoDropdownFormField(
//             label: ConstStrings.MaritalStatus,
//             options: ["متزوجة", "مطلقة", "أرملة"],
//             selectedValue: selectedMaritalStatus,
//             onChanged: (value) {
//               setState(() {
//                 selectedMaritalStatus = value;
//               });
//             },
//           ),
//           infoDropdownFormField(
//             label: ConstStrings.healthStatuOfMother,
//             options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
//             selectedValue: selectedHealthStatuOfMother,
//             onChanged: (value) {
//               setState(() {
//                 selectedHealthStatuOfMother = value;
//               });
//             },
//           ),
//           inputFormFieldWithIcon(
//             label:ConstStrings.NationalIDforMother,
//             controller: nationalIDforMotherController,
//             icon: Icons.numbers,
//             hint: ConstStrings.NationalIDforMother,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الرقم الوطني";
//               }
//               return null;
//             },
//           ),
//
//
//
//           yesNoSelector(
//             label: ConstStrings.IsMotherGuardian + "؟",
//             selectedValue: selectedAnswerForMotherGuardian,
//             onChanged: (value) {
//               setStateDialog(() {
//                 selectedAnswerForMotherGuardian = value;
//                 if (value == "نعم") {
//                   showGuardianDialog = false;
//                 } else {
//                   showGuardianDialog = true;
//                 }
//               });
//             },
//           ),
//
//           yesNoSelector(
//             label: ConstStrings.IsMotherProvider + "؟",
//             selectedValue: selectedAnswerForMotherProvider,
//             onChanged: (value) {
//               setStateDialog(() {
//                 selectedAnswerForMotherProvider = value;
//                 if (value == "نعم") {
//                   showProviderDialog = false;
//                 } else {
//                   showProviderDialog = true;
//                 }
//               });
//             },
//           ),
//         ],
//         primaryButtonText: ConstStrings.following,
//         primaryButtonIcon: Icons.skip_previous,
//         primaryButtonAction: () {fatherDialog();},
//         secondaryButtonText: ConstStrings.Ignore,
//         secondaryButtonIcon: Icons.undo,
//         secondaryButtonAction: () => Navigator.pop(context),
//     );
//
//
// }
//   void fatherDialog(){
//     return  showCustomDialog(
//         context: context,
//         title: ConstStrings.EnterInformationOfFather,
//         contentBuilder: (setStateDialog)=> [
//           inputFormFieldWithIcon(
//             label: ConstStrings.FatherName,
//             controller: FatherNameController,
//             icon: Icons.person,
//             hint: ConstStrings.FatherName,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الاسم";
//               }
//               return null;
//             },
//           ),
//
//           infoDropdownFormField(
//             label: ConstStrings.healthStatuOfFather,
//             options: ["بحالة صحية جيدة", "مريض", "متوفى"],
//             selectedValue: selectedHealthStatuOfFather,
//             onChanged: (value) {
//               setState(() {
//                 selectedHealthStatuOfFather = value;
//               });
//             },
//           ),
//           inputFormFieldWithIcon(
//             label:ConstStrings.NationalIDforFather,
//             controller: nationalIDforFatherController,
//             icon: Icons.numbers,
//             hint: ConstStrings.NationalIDforFather,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الرقم الوطني";
//               }
//               return null;
//             },
//           ),
//
//
//           if (showGuardianDialog)
//             yesNoSelector(
//               label: ConstStrings.IsFatherGuardian + "؟",
//               selectedValue: selectedAnswerForFatherGuardian,
//               onChanged: (value) {
//                 setStateDialog(() {
//                   selectedAnswerForFatherGuardian = value;
//                   if (value == "نعم") {
//                     showGuardianDialog = false;
//                   }
//                 });
//               },
//             ),
//
//           if (showProviderDialog)
//             yesNoSelector(
//               label: ConstStrings.IsFatherProvider + "؟",
//               selectedValue: selectedAnswerForFatherProvider,
//               onChanged: (value) {
//                 setStateDialog(() {
//                   selectedAnswerForFatherProvider = value;
//                   if (value == "نعم") {
//                     showProviderDialog = false;
//                   }
//                 });
//               },
//             ),
//
//         ],
//         primaryButtonText: ConstStrings.following,
//         primaryButtonIcon: Icons.skip_previous,
//         primaryButtonAction: () {
//           // ProviderDialog();
//           if (showProviderDialog) {
//             ProviderDialog();
//           } else if (showGuardianDialog) {
//             GuardianDialog();
//           } else {
//             familyDialog();
//           }
//           },
//         secondaryButtonText: ConstStrings.previous,
//         secondaryButtonIcon: Icons.skip_next,
//         secondaryButtonAction: ()=>Navigator.pop(context)
//     );
//
//
//   }
//   void ProviderDialog(){
//     return  showCustomDialog(
//         context: context,
//         title: ConstStrings.EnterInformationOfProvider,
//         contentBuilder: (setStateDialog)=> [
//           inputFormFieldWithIcon(
//             label: ConstStrings.NameOfProvider,
//             controller: NameOfProviderController,
//             icon: Icons.person,
//             hint: ConstStrings.NameOfProvider,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الاسم";
//               }
//               return null;
//             },
//           ),
//
//           infoDropdownFormField(
//             label: ConstStrings.RelationshipOfProvider,
//             options: [ConstStrings.grandfather, ConstStrings.grandmother,
//               ConstStrings.uncle,ConstStrings.aunt,
//               ConstStrings.TheUncle,ConstStrings.Aunt],
//             selectedValue: selectedRelationshipOfProvider,
//             onChanged: (value) {
//               setState(() {
//                 selectedRelationshipOfProvider = value;
//               });
//             },
//           ),
//
//
//         ],
//         primaryButtonText: ConstStrings.following,
//         primaryButtonIcon: Icons.skip_previous,
//         primaryButtonAction: () {
//           // GuardianDialog();
//           if (showGuardianDialog) {
//             GuardianDialog();
//           } else {
//             familyDialog();
//           }
//           },
//         secondaryButtonText: ConstStrings.previous,
//         secondaryButtonIcon: Icons.skip_next,
//         secondaryButtonAction: () =>Navigator.pop(context)
//     );
//
//
//   }
//   void GuardianDialog(){
//     return  showCustomDialog(
//         context: context,
//         title: ConstStrings.EnterInformationOfGuardian,
//         contentBuilder: (setStateDialog)=> [
//           inputFormFieldWithIcon(
//             label: ConstStrings.NameOfGuardian,
//             controller: NameOfGuardianController,
//             icon: Icons.person,
//             hint: ConstStrings.NameOfGuardian,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال الاسم";
//               }
//               return null;
//             },
//           ),
//
//           infoDropdownFormField(
//             label: ConstStrings.relationshipOfGuardian,
//             options: [ConstStrings.grandfather, ConstStrings.grandmother,
//               ConstStrings.uncle,ConstStrings.aunt,
//               ConstStrings.TheUncle,ConstStrings.Aunt],
//             selectedValue: selectedRelationshipOfGuardian,
//             onChanged: (value) {
//               setState(() {
//                 selectedRelationshipOfGuardian = value;
//               });
//             },
//           ),
//
//
//         ],
//         primaryButtonText: ConstStrings.following,
//         primaryButtonIcon: Icons.skip_previous,
//         primaryButtonAction: () {familyDialog();},
//         secondaryButtonText: ConstStrings.previous,
//         secondaryButtonIcon: Icons.skip_next,
//         secondaryButtonAction: () => Navigator.pop(context)
//     );
//
//
//   }
//   void familyDialog(){
//     return  showCustomDialog(
//         context: context,
//         title: ConstStrings.EnterInformationOfFamily,
//         contentBuilder: (setStateDialog)=> [
//           infoDropdownFormField(
//             label: ConstStrings.NumberOfChildren,
//             options: ["1", "2", "3","4","5","6","7","8"],
//             selectedValue: selectedNumberOfChildren,
//             onChanged: (value) {
//               setState(() {
//                 selectedNumberOfChildren = value;
//               });
//             },
//           ),
//           inputFormFieldWithIcon(
//             label: ConstStrings.HousingInformation,
//             controller: homePlaceController,
//             icon: Icons.location_on,
//             hint: ConstStrings.PlaceOfResidence,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال مكان السكن";
//               }
//               return null;
//             },
//           ),
//
//           infoDropdownFormField(
//             label: ConstStrings.HousingStatus,
//             options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
//             selectedValue: selectedHousingStatus,
//             onChanged: (value) {
//               setState(() {
//                 selectedHousingStatus = value;
//               });
//             },
//           ),
//           infoDropdownFormField(
//             label: ConstStrings.NatureHfHousing,
//             options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
//             selectedValue: selectedNatureHfHousing,
//             onChanged: (value) {
//               setState(() {
//                 selectedNatureHfHousing = value;
//               });
//             },
//           ),
//           inputFormFieldWithIcon(
//             label:ConstStrings.ContactInformation,
//             controller: mobileNumberController,
//             icon: Icons.numbers,
//             hint: ConstStrings.mobileNumberOfGuardian,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال رقم الموبايل للوصي";
//               }
//               return null;
//             },
//           ),
//           inputFormFieldWithIcon(
//             label:'',
//             controller: landlinePhoneNumberController,
//             icon: Icons.numbers,
//             hint: ConstStrings.landlinePhoneNumber,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return "يرجى إدخال رقم الموبايل للوصي";
//               }
//               return null;
//             },
//           ),
//
//
//
//
//         ],
//         primaryButtonText: ConstStrings.Confirmation,
//         primaryButtonIcon: Icons.check,
//         primaryButtonAction: () {
//           Navigator.of(context).popUntil((route) => route.isFirst);
//         },
//         secondaryButtonText: ConstStrings.previous,
//         secondaryButtonIcon: Icons.skip_next,
//         secondaryButtonAction: () => Navigator.pop(context)
//     );
//
//
//   }

  void showFamilyInformationWizard(BuildContext context) {
    int currentStep = 0;

    String selectedAnswerForMotherGuardian = '';
    String selectedAnswerForMotherProvider = '';
    String selectedAnswerForFatherGuardian = '';
    String selectedAnswerForFatherProvider = '';
    bool showGuardianStep = true;
    bool showProviderStep = true;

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

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            final List<Widget> steps = [

              // Step 0 - الأم
              Column(
                children: [
                  inputFormFieldWithIcon(
                    label: ConstStrings.MotherName,
                    controller: nameController,
                    icon: Icons.person,
                    hint: ConstStrings.MotherName,
                    validator: (value) => null,
                  ),
                  infoDropdownFormField(
                    label: ConstStrings.MaritalStatus,
                    options: ["متزوجة", "مطلقة", "أرملة"],
                    selectedValue: selectedMaritalStatus,
                    onChanged: (value) => setStateDialog(() => selectedMaritalStatus = value),
                  ),
                  infoDropdownFormField(
                    label: ConstStrings.healthStatuOfMother,
                    options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
                    selectedValue: selectedHealthStatuOfMother,
                    onChanged: (value) => setStateDialog(() => selectedHealthStatuOfMother = value),
                  ),
                  inputFormFieldWithIcon(
                    label: ConstStrings.NationalIDforMother,
                    controller: nationalIDforMotherController,
                    icon: Icons.numbers,
                    hint: ConstStrings.NationalIDforMother,
                    validator: (value) => null,
                  ),
                  yesNoSelector(
                    label: ConstStrings.IsMotherGuardian + "؟",
                    selectedValue: selectedAnswerForMotherGuardian,
                    onChanged: (value) {
                      setStateDialog(() {
                        selectedAnswerForMotherGuardian = value;
                        showGuardianStep = value != "نعم";
                      });
                    },
                  ),
                  yesNoSelector(
                    label: ConstStrings.IsMotherProvider + "؟",
                    selectedValue: selectedAnswerForMotherProvider,
                    onChanged: (value) {
                      setStateDialog(() {
                        selectedAnswerForMotherProvider = value;
                        showProviderStep = value != "نعم";
                      });
                    },
                  ),
                ],
              ),

              // Step 1 - الأب
              Column(
                children: [
                  inputFormFieldWithIcon(
                    label: ConstStrings.FatherName,
                    controller: FatherNameController,
                    icon: Icons.person,
                    hint: ConstStrings.FatherName,
                    validator: (value) => null,
                  ),
                  infoDropdownFormField(
                    label: ConstStrings.healthStatuOfFather,
                    options: ["بحالة صحية جيدة", "مريض", "متوفى"],
                    selectedValue: selectedHealthStatuOfFather,
                    onChanged: (value) => setStateDialog(() => selectedHealthStatuOfFather = value),
                  ),
                  inputFormFieldWithIcon(
                    label: ConstStrings.NationalIDforFather,
                    controller: nationalIDforFatherController,
                    icon: Icons.numbers,
                    hint: ConstStrings.NationalIDforFather,
                    validator: (value) => null,
                  ),
                  if (showGuardianStep)
                    yesNoSelector(
                      label: ConstStrings.IsFatherGuardian + "؟",
                      selectedValue: selectedAnswerForFatherGuardian,
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedAnswerForFatherGuardian = value;
                          if (value == "نعم") showGuardianStep = false;
                        });
                      },
                    ),
                  if (showProviderStep)
                    yesNoSelector(
                      label: ConstStrings.IsFatherProvider + "؟",
                      selectedValue: selectedAnswerForFatherProvider,
                      onChanged: (value) {
                        setStateDialog(() {
                          selectedAnswerForFatherProvider = value;
                          if (value == "نعم") showProviderStep = false;
                        });
                      },
                    ),
                ],
              ),

              // Step 2 - المعيل
              if (showProviderStep)
                Column(
                  children: [
                    inputFormFieldWithIcon(
                      label: ConstStrings.NameOfProvider,
                      controller: NameOfProviderController,
                      icon: Icons.person,
                      hint: ConstStrings.NameOfProvider,
                      validator: (value) => null,
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.RelationshipOfProvider,
                      options: [
                        ConstStrings.grandfather,
                        ConstStrings.grandmother,
                        ConstStrings.uncle,
                        ConstStrings.aunt,
                        ConstStrings.TheUncle,
                        ConstStrings.Aunt
                      ],
                      selectedValue: selectedRelationshipOfProvider,
                      onChanged: (value) => setStateDialog(() => selectedRelationshipOfProvider = value),
                    ),
                  ],
                ),

              // Step 3 - الوصي
              if (showGuardianStep)
                Column(
                  children: [
                    inputFormFieldWithIcon(
                      label: ConstStrings.NameOfGuardian,
                      controller: NameOfGuardianController,
                      icon: Icons.person,
                      hint: ConstStrings.NameOfGuardian,
                      validator: (value) => null,
                    ),
                    infoDropdownFormField(
                      label: ConstStrings.relationshipOfGuardian,
                      options: [
                        ConstStrings.grandfather,
                        ConstStrings.grandmother,
                        ConstStrings.uncle,
                        ConstStrings.aunt,
                        ConstStrings.TheUncle,
                        ConstStrings.Aunt
                      ],
                      selectedValue: selectedRelationshipOfGuardian,
                      onChanged: (value) => setStateDialog(() => selectedRelationshipOfGuardian = value),
                    ),
                  ],
                ),

              // Step 4 - العائلة
              Column(
                children: [
                  infoDropdownFormField(
                    label: ConstStrings.NumberOfChildren,
                    options: ["1", "2", "3", "4", "5", "6", "7", "8"],
                    selectedValue: selectedNumberOfChildren,
                    onChanged: (value) => setStateDialog(() => selectedNumberOfChildren = value),
                  ),
                  inputFormFieldWithIcon(
                    label: ConstStrings.HousingInformation,
                    controller: homePlaceController,
                    icon: Icons.location_on,
                    hint: ConstStrings.PlaceOfResidence,
                    validator: (value) => null,
                  ),
                  infoDropdownFormField(
                    label: ConstStrings.HousingStatus,
                    options: [ConstStrings.Good, ConstStrings.Middle, ConstStrings.Bad],
                    selectedValue: selectedHousingStatus,
                    onChanged: (value) => setStateDialog(() => selectedHousingStatus = value),
                  ),
                  infoDropdownFormField(
                    label: ConstStrings.NatureHfHousing,
                    options: [ConstStrings.King, ConstStrings.Fare, ConstStrings.Hosting],
                    selectedValue: selectedNatureHfHousing,
                    onChanged: (value) => setStateDialog(() => selectedNatureHfHousing = value),
                  ),
                  inputFormFieldWithIcon(
                    label: ConstStrings.ContactInformation,
                    controller: mobileNumberController,
                    icon: Icons.phone_android,
                    hint: ConstStrings.mobileNumberOfGuardian,
                    validator: (value) => null,
                  ),
                  inputFormFieldWithIcon(
                    label: '',
                    controller: landlinePhoneNumberController,
                    icon: Icons.phone,
                    hint: ConstStrings.landlinePhoneNumber,
                    validator: (value) => null,
                  ),
                ],
              ),
            ];

            final isLastStep = currentStep >= steps.length - 1;

            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              backgroundColor: ConstColors.gray,
              child: Container(
                padding: const EdgeInsets.all(20),
                width: MediaQuery.of(context).size.width * 0.6,
                height: MediaQuery.of(context).size.height * 0.75,
                child: Column(
                  children: [
                    Text(
                      "إدخال معلومات العائلة",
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
                          style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                          onPressed: currentStep == 0 ? () => Navigator.pop(context) : () => setStateDialog(() => currentStep--),
                          icon: Icon(currentStep == 0 ? Icons.close : Icons.arrow_back_ios, color: Colors.white),
                          label: Text(currentStep == 0 ? "إلغاء" : "السابق", style: const TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                          onPressed: () {
                            if (isLastStep) {
                              Navigator.pop(context); // أو أي إجراء حفظ نهائي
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
            );
          },
        );
      },
    );
  }

}
