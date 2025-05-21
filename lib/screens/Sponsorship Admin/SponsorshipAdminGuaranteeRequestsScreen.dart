import 'package:flutter/material.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'SponsorshipAdminFamilyInformationForSOS_Screen.dart';
import 'SponsorshipAdminGuaranteeRequestsFamilyInformationScreen.dart';

class SponsorshipAdminGuaranteeRequestsScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminGuaranteeRequestsScreen> createState() => _SponsorshipAdminGuaranteeRequestsScreenState();
}

class _SponsorshipAdminGuaranteeRequestsScreenState extends State<SponsorshipAdminGuaranteeRequestsScreen> {
  final TextEditingController searchController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController nationalIDforMotherController = TextEditingController();
  TextEditingController FatherNameController = TextEditingController();
  TextEditingController nationalIDforFatherController = TextEditingController();
  TextEditingController NameOfProviderController = TextEditingController();
  TextEditingController NameOfGuardianController = TextEditingController();

  String selectedAnswerForMotherProvider = "";
  String? selectedHealthStatuOfMother ;
  String selectedAnswerForMotherGuardian = "";
  String? selectedMaritalStatus ;

  String selectedAnswerForFatherProvider = "";
  String? selectedHealthStatuOfFather ;
  String selectedAnswerForFatherGuardian = "";

  String? selectedRelationshipOfProvider ;

  String? selectedRelationshipOfGuardian ;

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
                  motherDialog();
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

void motherDialog(){
    return  showCustomDialog(
        context: context,
        title: ConstStrings.EnterInformationOfMother,
        contentBuilder: (setStateDialog)=> [
          inputFormFieldWithIcon(
            label: ConstStrings.MotherName,
            controller: nameController,
            icon: Icons.person,
            hint: ConstStrings.MotherName,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الاسم";
              }
              return null;
            },
          ),
          infoDropdownFormField(
            label: ConstStrings.MaritalStatus,
            options: ["متزوجة", "مطلقة", "أرملة"],
            selectedValue: selectedMaritalStatus,
            onChanged: (value) {
              setState(() {
                selectedMaritalStatus = value;
              });
            },
          ),
          infoDropdownFormField(
            label: ConstStrings.healthStatuOfMother,
            options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
            selectedValue: selectedHealthStatuOfMother,
            onChanged: (value) {
              setState(() {
                selectedHealthStatuOfMother = value;
              });
            },
          ),
          inputFormFieldWithIcon(
            label:ConstStrings.NationalIDforMother,
            controller: nationalIDforMotherController,
            icon: Icons.numbers,
            hint: ConstStrings.NationalIDforMother,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الرقم الوطني";
              }
              return null;
            },
          ),

          yesNoSelector(
            label: ConstStrings.IsMotherGuardian+"؟",
            selectedValue: selectedAnswerForMotherGuardian,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForMotherGuardian = value;
              });
            },
          ),
          yesNoSelector(
            label: ConstStrings.IsMotherProvider+"؟",
            selectedValue: selectedAnswerForMotherProvider,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForMotherProvider = value;
              });
            },
          ),


        ],
        primaryButtonText: ConstStrings.following,
        primaryButtonIcon: Icons.skip_previous,
        primaryButtonAction: () {fatherDialog();},
        secondaryButtonText: ConstStrings.Ignore,
        secondaryButtonIcon: Icons.undo,
        secondaryButtonAction: () => Navigator.pop(context),
    );


}
  void fatherDialog(){
    return  showCustomDialog(
        context: context,
        title: ConstStrings.EnterInformationOfFather,
        contentBuilder: (setStateDialog)=> [
          inputFormFieldWithIcon(
            label: ConstStrings.FatherName,
            controller: FatherNameController,
            icon: Icons.person,
            hint: ConstStrings.FatherName,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الاسم";
              }
              return null;
            },
          ),

          infoDropdownFormField(
            label: ConstStrings.healthStatuOfFather,
            options: ["بحالة صحية جيدة", "مريض", "متوفى"],
            selectedValue: selectedHealthStatuOfFather,
            onChanged: (value) {
              setState(() {
                selectedHealthStatuOfFather = value;
              });
            },
          ),
          inputFormFieldWithIcon(
            label:ConstStrings.NationalIDforFather,
            controller: nationalIDforFatherController,
            icon: Icons.numbers,
            hint: ConstStrings.NationalIDforFather,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الرقم الوطني";
              }
              return null;
            },
          ),

          yesNoSelector(
            label: ConstStrings.IsFatherGuardian+"؟",
            selectedValue: selectedAnswerForFatherGuardian,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForFatherGuardian = value;
              });
            },
          ),
          yesNoSelector(
            label: ConstStrings.IsFatherProvider+"؟",
            selectedValue: selectedAnswerForFatherProvider,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForFatherProvider = value;
              });
            },
          ),


        ],
        primaryButtonText: ConstStrings.following,
        primaryButtonIcon: Icons.skip_previous,
        primaryButtonAction: () {ProviderDialog();},
        secondaryButtonText: ConstStrings.previous,
        secondaryButtonIcon: Icons.skip_next,
        secondaryButtonAction: ()=>Navigator.pop(context)
    );


  }
  void ProviderDialog(){
    return  showCustomDialog(
        context: context,
        title: ConstStrings.EnterInformationOfProvider,
        contentBuilder: (setStateDialog)=> [
          inputFormFieldWithIcon(
            label: ConstStrings.NameOfProvider,
            controller: NameOfProviderController,
            icon: Icons.person,
            hint: ConstStrings.NameOfProvider,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الاسم";
              }
              return null;
            },
          ),

          infoDropdownFormField(
            label: ConstStrings.RelationshipOfProvider,
            options: [ConstStrings.grandfather, ConstStrings.grandmother,
              ConstStrings.uncle,ConstStrings.aunt,
              ConstStrings.TheUncle,ConstStrings.Aunt],
            selectedValue: selectedRelationshipOfProvider,
            onChanged: (value) {
              setState(() {
                selectedRelationshipOfProvider = value;
              });
            },
          ),


        ],
        primaryButtonText: ConstStrings.following,
        primaryButtonIcon: Icons.skip_previous,
        primaryButtonAction: () {fatherDialog();},
        secondaryButtonText: ConstStrings.previous,
        secondaryButtonIcon: Icons.skip_next,
        secondaryButtonAction: () =>Navigator.pop(context)
    );


  }
  void GuardianDialog(){
    return  showCustomDialog(
        context: context,
        title: ConstStrings.EnterInformationOfGuardian,
        contentBuilder: (setStateDialog)=> [
          inputFormFieldWithIcon(
            label: ConstStrings.NameOfGuardian,
            controller: NameOfGuardianController,
            icon: Icons.person,
            hint: ConstStrings.NameOfGuardian,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الاسم";
              }
              return null;
            },
          ),

          infoDropdownFormField(
            label: ConstStrings.relationshipOfGuardian,
            options: [ConstStrings.grandfather, ConstStrings.grandmother,
              ConstStrings.uncle,ConstStrings.aunt,
              ConstStrings.TheUncle,ConstStrings.Aunt],
            selectedValue: selectedRelationshipOfGuardian,
            onChanged: (value) {
              setState(() {
                selectedRelationshipOfGuardian = value;
              });
            },
          ),


        ],
        primaryButtonText: ConstStrings.following,
        primaryButtonIcon: Icons.skip_previous,
        primaryButtonAction: () {},
        secondaryButtonText: ConstStrings.previous,
        secondaryButtonIcon: Icons.skip_next,
        secondaryButtonAction: () => Navigator.pop(context)
    );


  }
  void familyDialog(){
    return  showCustomDialog(
        context: context,
        title: ConstStrings.EnterInformationOfFamily,
        contentBuilder: (setStateDialog)=> [
          infoDropdownFormField(
            label: ConstStrings.MaritalStatus,
            options: ["متزوجة", "مطلقة", "أرملة"],
            selectedValue: selectedMaritalStatus,
            onChanged: (value) {
              setState(() {
                selectedMaritalStatus = value;
              });
            },
          ),
          inputFormFieldWithIcon(
            label: ConstStrings.HousingInformation,
            controller: nameController,
            icon: Icons.person,
            hint: ConstStrings.MotherName,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الاسم";
              }
              return null;
            },
          ),
          infoDropdownFormField(
            label: ConstStrings.MaritalStatus,
            options: ["متزوجة", "مطلقة", "أرملة"],
            selectedValue: selectedMaritalStatus,
            onChanged: (value) {
              setState(() {
                selectedMaritalStatus = value;
              });
            },
          ),
          infoDropdownFormField(
            label: ConstStrings.healthStatuOfMother,
            options: ["بحالة صحية جيدة", "مريضة", "متوفاة"],
            selectedValue: selectedHealthStatuOfMother,
            onChanged: (value) {
              setState(() {
                selectedHealthStatuOfMother = value;
              });
            },
          ),
          inputFormFieldWithIcon(
            label:ConstStrings.NationalIDforMother,
            controller: nationalIDforMotherController,
            icon: Icons.numbers,
            hint: ConstStrings.NationalIDforMother,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "يرجى إدخال الرقم الوطني";
              }
              return null;
            },
          ),

          yesNoSelector(
            label: ConstStrings.IsMotherGuardian+"؟",
            selectedValue: selectedAnswerForMotherGuardian,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForMotherGuardian = value;
              });
            },
          ),
          yesNoSelector(
            label: ConstStrings.IsMotherProvider+"؟",
            selectedValue: selectedAnswerForMotherProvider,
            onChanged: (value) {
              print("Selected: $value");

              setStateDialog(() {
                selectedAnswerForMotherProvider = value;
              });
            },
          ),


        ],
        primaryButtonText: ConstStrings.following,
        primaryButtonIcon: Icons.skip_previous,
        primaryButtonAction: () {},
        secondaryButtonText: ConstStrings.Ignore,
        secondaryButtonIcon: Icons.undo,
        secondaryButtonAction: () => Navigator.pop(context)
    );


  }


}
