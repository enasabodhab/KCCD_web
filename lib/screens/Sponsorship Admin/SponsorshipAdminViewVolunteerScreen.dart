import 'package:flutter/material.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../component/button_component.dart';
import '../../component/dialog_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';
import 'SponsorshipAdminProfailVolunteerScreen.dart';

class SponsorshipAdminViewVolunteerScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminViewVolunteerScreen> createState() => _SponsorshipAdminViewVolunteerScreenState();
}

class _SponsorshipAdminViewVolunteerScreenState extends State<SponsorshipAdminViewVolunteerScreen> {
  final TextEditingController searchController = TextEditingController();
  // List<String> selectedCategories = [];
  // List<String> allCategories = [ConstStrings.Children_of_the_martyrs,ConstStrings.Orphaned_children,ConstStrings.Children_of_a_divorced_mother,ConstStrings.Children_of_a_sick_father,ConstStrings.Miscellaneous];
  //
  // String? selectedGender ;
  //
  //
  // final List<String> personTypes = [ConstStrings.Families,ConstStrings.Individual,ConstStrings.Mothers];
  // final List<String> SponsorshipType = [ConstStrings.dependentsOfAssociation,ConstStrings.dependentsFromExternalParties];
  //
  // final List<String> FamilySize = ['1', '2', '3', '4', '5', '6'];
  // final List<String> classification =  [ConstStrings.Children_of_the_martyrs,ConstStrings.Orphaned_children,ConstStrings.Children_of_a_divorced_mother,ConstStrings.Children_of_a_sick_father,ConstStrings.Miscellaneous];
  //
  //
  // String? SelectCategory;
  //
  // String? SelectSponsorshipType;
  // String? selectedPersonType;
  // String? selectedFamilySize ;
  // String? selectedFilter;


  // bool isSelected(String filter) => selectedFilters.contains(filter);

  // List<String> selectedFilters = [];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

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

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          // SizedBox(height: 10),
          //
          // buildHeader(screenHeight * 0.06,screenWidth * 0.06, screenWidth * 0.009,),

          SizedBox(height: 20),

          ListOfFamilies() ,

        ],
      ),
    );


  }


  // Widget buildHeader(buttonHeight,buttonWidth,fontSize){
  //   return   Row(
  //     children: [
  //       Expanded(
  //         child: SizedBox(
  //           height: 40,
  //           child: SingleChildScrollView(
  //             scrollDirection: Axis.horizontal,
  //             child: Row(
  //               children: [
  //
  //
  //
  //
  //                 buildSelectableButton(
  //                   context: context,
  //                   label:ConstStrings.Everyone,
  //                   isSelected: selectedFilter == ConstStrings.Everyone,
  //                   onTap: () {
  //                     setState(() {
  //                       selectedFilter =ConstStrings.Everyone;
  //                     });
  //                   },
  //                 ),
  //
  //                 SizedBox(width: 12),
  //                 buildSelectableButton(
  //                   context: context,
  //                   label:"الكفالة",
  //                   isSelected: selectedFilter == "الكفالة",
  //                   onTap: () {
  //                     setState(() {
  //                       selectedFilter ="الكفالة";
  //                     });
  //                   },
  //                 ),
  //
  //                 SizedBox(width: 12),
  //                 buildSelectableButton(
  //                   context: context,
  //                   label:"دورات الصغار ",
  //                   isSelected: selectedFilter == "دورات الصغار ",
  //                   onTap: () {
  //                     setState(() {
  //                       selectedFilter ="دورات الصغار ";
  //                     });
  //                   },
  //                 ),
  //
  //                 SizedBox(width: 12),
  //                 buildSelectableButton(
  //                   context: context,
  //                   label:"دورات الكبار",
  //                   isSelected: selectedFilter == "دورات الكبار",
  //                   onTap: () {
  //                     setState(() {
  //                       selectedFilter ="دورات الكبار";
  //                     });
  //                   },
  //                 ),
  //
  //                 SizedBox(width: 12),
  //                 buildSelectableButton(
  //                   context: context,
  //                   label:"المتطوعين العامين ",
  //                   isSelected: selectedFilter == "المتطوعين العامين ",
  //                   onTap: () {
  //                     setState(() {
  //                       selectedFilter ="المتطوعين العامين ";
  //                     });
  //                   },
  //                 ),
  //
  //                 SizedBox(width: 12),
  //
  //               ],
  //             ),
  //           ),
  //         ),
  //       ),
  //
  //       // SizedBox(width: 10),
  //       // TextButton(
  //       //   onPressed: () {
  //       //     // print("الفلاتر المحددة: $selectedFilters - النوع: $selectedPersonType");
  //       //   },
  //       //   child: Text(ConstStrings.Done,
  //       //     style: TextStyle(fontSize: 16,
  //       //         fontWeight:FontWeight.bold,
  //       //         color: ConstColors.darkBlue ),
  //       //   ),
  //       // ),
  //       SizedBox(width: 10),
  //
  //       PopupMenuButton<String>(
  //         tooltip: ConstStrings.Distribution,
  //         onSelected: (value) {
  //           if (value == ConstStrings.Summer_outfit) {
  //
  //             showCustomDialog(
  //                 contentBuilder: (setStateDialog)=> [
  //                   infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
  //                   // inputField(label: "عدد الأطفال", controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
  //                   // infoDropdownFormField(
  //                   //   label: "الجنس",
  //                   //   options: ["ذكر", "أنثى"],
  //                   //   selectedValue: selectedGender,
  //                   //   onChanged: (value) {
  //                   //     setState(() {
  //                   //       selectedGender = value;
  //                   //     });
  //                   //   },
  //                   // ),
  //
  //                 ],
  //                 context: context,
  //                 title: ConstStrings.Distribution_summer_clothing,
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //
  //           }
  //           else if (value == ConstStrings.WinterClothes) {
  //             showCustomDialog(
  //                 context: context,
  //                 title: ConstStrings.DistributionWinterClothing,
  //                 contentBuilder: (setStateDialog)=> [
  //                   infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
  //                   // inputField(label: "عدد الأطفال", controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
  //                   // infoDropdownFormField(
  //                   //   label: "الجنس",
  //                   //   options: ["ذكر", "أنثى"],
  //                   //   selectedValue: selectedGender,
  //                   //   onChanged: (value) {
  //                   //     setState(() {
  //                   //       selectedGender = value;
  //                   //     });
  //                   //   },
  //                   // ),
  //
  //                 ],
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //
  //
  //           }
  //           else if (value == ConstStrings.SummerShoes) {
  //             showCustomDialog(
  //                 context: context,
  //                 title: ConstStrings.DistributionSummerShoes,
  //                 contentBuilder: (setStateDialog)=> [
  //                   infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
  //                   // inputField(label: "عدد الأطفال", controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
  //                   // infoDropdownFormField(
  //                   //   label: "الجنس",
  //                   //   options: ["ذكر", "أنثى"],
  //                   //   selectedValue: selectedGender,
  //                   //   onChanged: (value) {
  //                   //     setState(() {
  //                   //       selectedGender = value;
  //                   //     });
  //                   //   },
  //                   // ),
  //
  //                 ],
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //
  //           }
  //           else if (value == ConstStrings.WinterShoes) {
  //             showCustomDialog(
  //                 context: context,
  //                 title: ConstStrings.DistributionWinterShoes,
  //                 contentBuilder: (setStateDialog)=> [
  //                   infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
  //                   // inputField(label: "عدد الأطفال", controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
  //                   // infoDropdownFormField(
  //                   //   label: "الجنس",
  //                   //   options: ["ذكر", "أنثى"],
  //                   //   selectedValue: selectedGender,
  //                   //   onChanged: (value) {
  //                   //     setState(() {
  //                   //       selectedGender = value;
  //                   //     });
  //                   //   },
  //                   // ),
  //
  //                 ],
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //
  //           }
  //           else if (value == ConstStrings.Stationery) {
  //             showCustomDialog(
  //                 context: context,
  //                 title: ConstStrings.DistributionStationery,
  //                 contentBuilder: (setStateDialog)=> [
  //                   infoDisplay(label: ConstStrings.NumberOfAvailableBags, value: "400"),
  //                   // inputField(label: "عدد الأطفال", controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
  //                   // infoDropdownFormField(
  //                   //   label: "الجنس",
  //                   //   options: ["ذكر", "أنثى"],
  //                   //   selectedValue: selectedGender,
  //                   //   onChanged: (value) {
  //                   //     setState(() {
  //                   //       selectedGender = value;
  //                   //     });
  //                   //   },
  //                   // ),
  //
  //                 ],
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //
  //
  //           }
  //           else if (value == ConstStrings.Other) {
  //             showCustomDialog(
  //                 context: context,
  //                 title: '',
  //                 contentBuilder: (setStateDialog)=> [
  //                   inputField(label: ConstStrings.NameOfDistribution, controller: TextEditingController()),
  //                   categorySelector(
  //                     context: context,
  //                     allCategories:allCategories,
  //                     selectedCategories: selectedCategories,
  //
  //                     onCategoriesSelected: (newSelected) {
  //                       setState(() {
  //                         selectedCategories = newSelected;
  //                       });
  //                     },      ),
  //                   inputField(label: ConstStrings.correspondingValueForDistribution, controller: TextEditingController()),
  //
  //
  //                 ],
  //                 primaryButtonText: ConstStrings.Confirmation,
  //                 primaryButtonIcon: Icons.check,
  //                 primaryButtonAction: () {},
  //                 secondaryButtonText: ConstStrings.Ignore,
  //                 secondaryButtonIcon: Icons.undo,
  //                 secondaryButtonAction: () => Navigator.pop(context));
  //
  //
  //           };
  //         },
  //         icon: Icon(
  //           Icons.add,
  //           size: 30,
  //           color:ConstColors.darkBlue,
  //         ),
  //         itemBuilder: (BuildContext context) => [
  //           PopupMenuItem(
  //             value: ConstStrings.Summer_outfit,
  //             child: Text(ConstStrings.Summer_outfit),
  //           ),
  //           PopupMenuItem(
  //             value: ConstStrings.WinterClothes,
  //             child: Text(ConstStrings.WinterClothes),
  //           ),
  //           PopupMenuItem(
  //             value: ConstStrings.SummerShoes,
  //             child: Text(ConstStrings.SummerShoes),
  //           ),
  //           PopupMenuItem(
  //             value:ConstStrings.WinterShoes,
  //             child: Text(ConstStrings.WinterShoes),
  //           ),
  //           PopupMenuItem(
  //             value: ConstStrings.Stationery,
  //             child: Text(ConstStrings.Stationery),
  //           ),
  //           PopupMenuItem(
  //             value:ConstStrings.Other,
  //             child: Text(ConstStrings.Other),
  //           ),
  //         ],
  //       )
  //
  //     ],
  //   );
  //
  // }
  Widget ListOfFamilies(){
    return  Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            // maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
            // mainAxisSpacing: 16,
            // crossAxisSpacing: 16,
            // childAspectRatio: 1, // نسبة العرض إلى الارتفاع

            maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1, // نسبة العرض إلى الارتفاع
            mainAxisExtent: 250
        ),

        itemCount: 12,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              buildCustomCard(

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    labeledText("اسم المتطوع", "محمد أحمد محمد أحمد"),
                    SizedBox(
                      height: 5,
                    ),
                    // labeledText("برناج التطوع ", "كفالة"),
                    labeledText("الجنس", "ذكر"),
                    // labeledText(ConstStrings.TotalBalance, "500 ل.س"),
                  ],
                ),
                icon:Icons.person,

              )

                  .animate()
                  .fade(delay: (100 * index).ms, duration: 300.ms)
                  .scale(begin: Offset(0.95, 0.95)),
              Positioned(
                bottom: 25,
                left: 20,
                child: TextButton(
                  onPressed: () {
                    Navigat_To(context,SponsorshipAdminProfailVolunteerScreen());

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

}
