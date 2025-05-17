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
import 'SponsorshipAdminChildInformationScreen.dart';
import 'SponsorshipAdminFamilyInformationScreen.dart';

class SponsorshipAdminFamiliesScreen extends StatefulWidget {
  @override
  State<SponsorshipAdminFamiliesScreen> createState() => _SponsorshipAdminFamiliesScreenState();
}

class _SponsorshipAdminFamiliesScreenState extends State<SponsorshipAdminFamiliesScreen> {
  final TextEditingController searchController = TextEditingController();
  List<String> selectedCategories = [];
  List<String> allCategories = [ConstStrings.Children_of_the_martyrs,ConstStrings.Orphaned_children,ConstStrings.Children_of_a_divorced_mother,ConstStrings.Children_of_a_sick_father,ConstStrings.Miscellaneous];


  // final List<String> filters = [ "الكل"];

  final List<String> personTypes = [ConstStrings.Families,ConstStrings.Individual,ConstStrings.Mothers];
  final List<String> SponsorshipType = [ConstStrings.dependentsOfAssociation,ConstStrings.dependentsFromExternalParties];

  final List<String> FamilySize = ['1', '2', '3', '4', '5', '6'];
  final List<String> classification =  [ConstStrings.Children_of_the_martyrs,ConstStrings.Orphaned_children,ConstStrings.Children_of_a_divorced_mother,ConstStrings.Children_of_a_sick_father,ConstStrings.Miscellaneous];


  String? SelectCategory;

  String? SelectSponsorshipType;
  String? selectedPersonType;
  String? selectedFamilySize ;
  String? selectedFilter;


  bool isSelected(String filter) => selectedFilters.contains(filter);

  List<String> selectedFilters = [];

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


          SizedBox(height: 10),

           buildHeader(screenHeight * 0.06,screenWidth * 0.06, screenWidth * 0.009,),

          SizedBox(height: 20),

          ListOfFamilies() ,

        ],
      ),
    );


  }


  Widget buildHeader(buttonHeight,buttonWidth,fontSize){
return   Row(
  children: [
    Expanded(
      child: SizedBox(
        height: 40,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [




              buildSelectableButton(
                context: context,
                label:ConstStrings.Everyone,
                isSelected: selectedFilter == ConstStrings.Everyone,
                onTap: () {
                  setState(() {
                    selectedFilter =ConstStrings.Everyone;
                  });
                },
              ),

              SizedBox(width: 12),

              buildCustomDropdown(
                value: SelectSponsorshipType,
                items: SponsorshipType,
                onChanged: (val) {
                  setState(() {
                    SelectSponsorshipType = val;
                  });
                },
                hint: ConstStrings.Type_of_sponsorship,
              ),
              SizedBox(width: 12),

              buildCustomDropdown(
                value: SelectCategory,
                items: classification,
                onChanged: (val) {
                  setState(() {
                    SelectCategory = val;
                  });
                },
                hint: ConstStrings.Classification,
              ),
              SizedBox(width: 12),

              buildCustomDropdown(
                value: selectedFamilySize,
                items: FamilySize,
                onChanged: (val) {
                  setState(() {
                    selectedFamilySize = val;
                  });
                },
                hint: ConstStrings.Number_of_individuals,
              ),
              SizedBox(width: 12),

              buildCustomDropdown(
                value: selectedPersonType,
                items: personTypes,
                onChanged: (val) {
                  setState(() {
                    selectedPersonType = val;
                  });
                },
                hint:ConstStrings.type,
              ),

            ],
          ),
        ),
      ),
    ),

    SizedBox(width: 10),
    TextButton(
      onPressed: () {
        // print("الفلاتر المحددة: $selectedFilters - النوع: $selectedPersonType");
      },
      child: Text(ConstStrings.Done,
        style: TextStyle(fontSize: 16,
            fontWeight:FontWeight.bold,
            color: ConstColors.darkBlue ),
      ),
    ),
    SizedBox(width: 10),

    PopupMenuButton<String>(
      tooltip: ConstStrings.Distribution,
      onSelected: (value) {
        if (value == ConstStrings.Summer_outfit) {
          showCustomDialog(
              // size:Size(buttonWidth, buttonHeight),
              // fontsize: fontSize,
              title: ConstStrings.Distribution_summer_clothing,
              context: context,
              fields1: [
                {'label': ConstStrings.NumberOfAvailableCoupons,
                  'value': '4000'},

              ],
              allCategories:allCategories ,
              selectedCategories: selectedCategories,
              onCategoriesSelected: (newSelected) {
                setState(() {
                  selectedCategories = newSelected;
                });
              },
              fields2: [
                {'label': ConstStrings.TotalNumberOfBeneficiaries,
                  'value': '20000'},

              ],
              onPressed: (){}
          );
          //
          // showDialog(
          //   context: context,
          //   builder: (BuildContext context) {
          //     List<String> selectedCategories = [];
          //     List<String> allCategories = ["أبناء الشهداء", "أبناء يتامى", "أمهات مطلقات", "أخرى"];
          //
          //     return StatefulBuilder(
          //       builder: (context, setState) {
          //         double dialogWidth = MediaQuery.of(context).size.width * 0.5;
          //         double dialogHeight = MediaQuery.of(context).size.height * 0.6;
          //
          //         if (MediaQuery.of(context).size.width < 600) {
          //           dialogWidth = MediaQuery.of(context).size.width * 0.8;
          //           dialogHeight = MediaQuery.of(context).size.height * 0.7;
          //         }
          //
          //         return Dialog(
          //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          //           child: Directionality(
          //             textDirection: TextDirection.rtl,
          //             child: Container(
          //               width: dialogWidth,
          //               height: dialogHeight,
          //               padding: EdgeInsets.all(20),
          //               child: Directionality(
          //                 textDirection: TextDirection.rtl,
          //                 child: Column(
          //                   children: [
          //
          //                     // ✅ 1. العنوان - ثابت
          //                     Center(
          //                       child: Column(
          //                         children: [
          //                           Text(
          //                             "توزيع لباس صيفي",
          //                             style: TextStyle(
          //                               fontSize: 20,
          //                               fontWeight: FontWeight.bold,
          //                               color: Colors.teal,
          //                             ),
          //                           ),
          //                           SizedBox(height: 4),
          //                           Container(
          //                             height: 1,
          //                             color: Colors.teal,
          //                             margin: EdgeInsets.symmetric(horizontal: 10),
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //
          //                     SizedBox(height: 20),
          //
          //                     // ✅ 2. المحتوى القابل للتمرير
          //                     Expanded(
          //                       child: SingleChildScrollView(
          //                         child: Column(
          //                           crossAxisAlignment: CrossAxisAlignment.stretch,
          //                           children: [
          //
          //                             // عدد الكوبونات
          //                             Text("عدد الكوبونات المتاح:", style: TextStyle(fontSize: 16)),
          //                             SizedBox(height: 6),
          //                             Container(
          //                               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          //                               decoration: BoxDecoration(
          //                                 border: Border.all(color: Colors.grey),
          //                                 borderRadius: BorderRadius.circular(8),
          //                               ),
          //                               child: Text("4000", style: TextStyle(fontSize: 16)),
          //                             ),
          //
          //                             SizedBox(height: 20),
          //                             Text("اختر التصنيف", style: TextStyle(fontSize: 16)),
          //                             SizedBox(height: 6),
          //
          //                             // زر اختيار التصنيفات
          //                             GestureDetector(
          //                               onTap: () async {
          //                                 final result = await showDialog<List<String>>(
          //                                   context: context,
          //                                   builder: (context) {
          //                                     List<String> tempSelected = List.from(selectedCategories);
          //
          //                                     return StatefulBuilder(
          //                                       builder: (context, setStateDialog) {
          //                                         return AlertDialog(
          //                                           title: Text("اختر التصنيفات"),
          //                                           content: SingleChildScrollView(
          //                                             child: Column(
          //                                               children: allCategories.map((category) {
          //                                                 return CheckboxListTile(
          //                                                   value: tempSelected.contains(category),
          //                                                   title: Text(category),
          //                                                   onChanged: (checked) {
          //                                                     setStateDialog(() {
          //                                                       if (checked == true) {
          //                                                         tempSelected.add(category);
          //                                                       } else {
          //                                                         tempSelected.remove(category);
          //                                                       }
          //                                                     });
          //                                                   },
          //                                                 );
          //                                               }).toList(),
          //                                             ),
          //                                           ),
          //                                           actions: [
          //                                             TextButton(
          //                                               onPressed: () => Navigator.pop(context, null),
          //                                               child: Text("إلغاء"),
          //                                             ),
          //                                             ElevatedButton(
          //                                               onPressed: () => Navigator.pop(context, tempSelected),
          //                                               child: Text("تأكيد"),
          //                                             ),
          //                                           ],
          //                                         );
          //                                       },
          //                                     );
          //                                   },
          //                                 );
          //
          //                                 if (result != null) {
          //                                   setState(() {
          //                                     selectedCategories = result;
          //                                   });
          //                                 }
          //                               },
          //
          //                               child: Container(
          //                                 padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          //                                 decoration: BoxDecoration(
          //                                   border: Border.all(color: Colors.grey),
          //                                   borderRadius: BorderRadius.circular(8),
          //                                 ),
          //                                 child: Text(
          //                                   selectedCategories.isEmpty
          //                                       ? "اختر"
          //                                       : "تم اختيار ${selectedCategories.length} تصنيف",
          //                                   style: TextStyle(fontSize: 16, color: Colors.black87),
          //                                 ),
          //                               ),
          //                             ),
          //
          //                             if (selectedCategories.isNotEmpty) ...[
          //                               SizedBox(height: 10),
          //                               Wrap(
          //                                 spacing: 6,
          //                                 children: selectedCategories
          //                                     .map((e) => Chip(
          //                                   label: Text(e),
          //                                   backgroundColor: Colors.teal.shade100,
          //                                 ))
          //                                     .toList(),
          //                               ),
          //                             ],
          //
          //                             SizedBox(height: 20),
          //                             Text("عدد المستفيدين الكلي:", style: TextStyle(fontSize: 16)),
          //                             SizedBox(height: 6),
          //                             Container(
          //                               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          //                               decoration: BoxDecoration(
          //                                 border: Border.all(color: Colors.grey),
          //                                 borderRadius: BorderRadius.circular(8),
          //                               ),
          //                               child: Text("40000", style: TextStyle(fontSize: 16)),
          //                             ),
          //                           ],
          //                         ),
          //                       ),
          //                     ),
          //
          //                     SizedBox(height: 20),
          //
          //                     // ✅ 3. الأزرار - ثابتة أسفل النافذة
          //                     Row(
          //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                       children: [
          //                         ElevatedButton(
          //                           style: ElevatedButton.styleFrom(
          //                             backgroundColor: Color(0xFFFFC107),
          //                             padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          //                           ),
          //                           onPressed: () => Navigator.pop(context),
          //                           child: Text("تجاهل", style: TextStyle(color: Colors.white)),
          //                         ),
          //                         ElevatedButton(
          //                           style: ElevatedButton.styleFrom(
          //                             backgroundColor: Color(0xFFFFC107),
          //                             padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
          //                           ),
          //                           onPressed: () {
          //                             // تنفيذ عملية التأكيد
          //                             Navigator.pop(context);
          //                           },
          //                           child: Text("تأكيد", style: TextStyle(color: Colors.white)),
          //                         ),
          //                       ],
          //                     ),
          //                   ],
          //                 ),
          //               ),
          //             ),
          //
          //           ),
          //         );
          //       },
          //     );
          //   },
          // );

        }
        else if (value == ConstStrings.WinterClothes) {

          showCustomDialog(
              // size:Size(buttonWidth, buttonHeight),
              // fontsize: fontSize,
              title: ConstStrings.DistributionWinterClothing,
              context: context,
              fields1: [
                {'label': ConstStrings.NumberOfAvailableCoupons,
                  'value': '4000'},

              ],
              allCategories:allCategories ,
              selectedCategories: selectedCategories,
              onCategoriesSelected: (newSelected) {
                setState(() {
                  selectedCategories = newSelected;
                });
              },
              fields2: [
                {'label':ConstStrings.TotalNumberOfBeneficiaries,
                  'value': '20000'},

              ],
              onPressed: (){}
          );

        }
        else if (value == ConstStrings.SummerShoes) {
          showCustomDialog(
              // size:Size(buttonWidth, buttonHeight),
              // fontsize: fontSize,
              title:ConstStrings.DistributionSummerShoes,
              context: context,
              fields1: [
                {'label': ConstStrings.NumberOfAvailableCoupons,
                  'value': '4000'},

              ],
              allCategories:allCategories ,
              selectedCategories: selectedCategories,
              onCategoriesSelected: (newSelected) {
                setState(() {
                  selectedCategories = newSelected;
                });
              },
              fields2: [
                {'label': ConstStrings.TotalNumberOfBeneficiaries,
                  'value': '20000'},

              ],
              onPressed: (){}
          );
        }
        else if (value == ConstStrings.WinterShoes) {
          showCustomDialog(
              // size:Size(buttonWidth, buttonHeight),
              // fontsize: fontSize,
              title: ConstStrings.DistributionWinterShoes,
              context: context,
              fields1: [
                {'label': ConstStrings.NumberOfAvailableCoupons,
                  'value': '4000'},

              ],
              allCategories:allCategories ,
              selectedCategories: selectedCategories,
              onCategoriesSelected: (newSelected) {
                setState(() {
                  selectedCategories = newSelected;
                });
              },
              fields2: [
                {'label': ConstStrings.TotalNumberOfBeneficiaries,
                  'value': '20000'},

              ],
              onPressed: (){}
          );
        }
        else if (value == ConstStrings.Stationery) {


          showCustomDialog(
              // size:Size(buttonWidth, buttonHeight),
              // fontsize: fontSize,
              title: ConstStrings.DistributionStationery,
              context: context,
              fields1: [
                {'label': ConstStrings.NumberOfAvailableBags,
                  'value': '4000'},

              ],
              allCategories:allCategories ,
              selectedCategories: selectedCategories,
              onCategoriesSelected: (newSelected) {
                setState(() {
                  selectedCategories = newSelected;
                });
              },
              fields2: [
                {'label': ConstStrings.TotalNumberOfBeneficiaries,
                  'value': '20000'},

              ],
              onPressed: (){}
          );
        }
        else if (value == ConstStrings.Other) {

        };
      },
      icon: Icon(
        Icons.add,
        size: 30,
        color:ConstColors.darkBlue,
      ),
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          value: ConstStrings.Summer_outfit,
          child: Text(ConstStrings.Summer_outfit),
        ),
        PopupMenuItem(
          value: ConstStrings.WinterClothes,
          child: Text(ConstStrings.WinterClothes),
        ),
        PopupMenuItem(
          value: ConstStrings.SummerShoes,
          child: Text(ConstStrings.SummerShoes),
        ),
        PopupMenuItem(
          value:ConstStrings.WinterShoes,
          child: Text(ConstStrings.WinterShoes),
        ),
        PopupMenuItem(
          value: ConstStrings.Stationery,
          child: Text(ConstStrings.Stationery),
        ),
        PopupMenuItem(
          value:ConstStrings.Other,
          child: Text(ConstStrings.Other),
        ),
      ],
    )

  ],
);

  }
  Widget ListOfFamilies(){
return  Expanded(
  child: GridView.builder(
    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1, // نسبة العرض إلى الارتفاع

        // maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
        // mainAxisSpacing: 10,
        // crossAxisSpacing: 10,
        // childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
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
                labeledText(ConstStrings.NameOfProvider, "محمد أحمد"),
                labeledText(ConstStrings.NumberOfChildren, "3"),
                labeledText(ConstStrings.Classification, "أولوية"),
                labeledText(ConstStrings.TotalBalance, "500 ل.س"),
              ],
            ),
            icon:Icons.people_outline,

          )

              .animate()
              .fade(delay: (100 * index).ms, duration: 300.ms)
              .scale(begin: Offset(0.95, 0.95)),
          Positioned(
            bottom: 25,
            left: 20,
            child: TextButton(
              onPressed: () {
                Navigat_To(context,SponsorshipAdminFamilyInformationScreen());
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
