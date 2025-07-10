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

  String? selectedGender ;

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
      contentBuilder: (setStateDialog)=> [
        infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
        // inputField(label: "عدد الأطفال", controller: TextEditingController()),
        categorySelector(
          context: context,
          allCategories:allCategories,
          selectedCategories: selectedCategories,

          onCategoriesSelected: (newSelected) {
            setState(() {
              selectedCategories = newSelected;
            });
          },      ),
        infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
        // infoDropdownFormField(
        //   label: "الجنس",
        //   options: ["ذكر", "أنثى"],
        //   selectedValue: selectedGender,
        //   onChanged: (value) {
        //     setState(() {
        //       selectedGender = value;
        //     });
        //   },
        // ),

      ],
          context: context,
          title: ConstStrings.Distribution_summer_clothing,
    primaryButtonText: ConstStrings.Confirmation,
    primaryButtonIcon: Icons.check,
    primaryButtonAction: () {},
    secondaryButtonText: ConstStrings.Ignore,
    secondaryButtonIcon: Icons.undo,
    secondaryButtonAction: () => Navigator.pop(context));



        }
        else if (value == ConstStrings.WinterClothes) {
          showCustomDialog(
              context: context,
              title: ConstStrings.DistributionWinterClothing,
              contentBuilder: (setStateDialog)=> [
                infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
                // inputField(label: "عدد الأطفال", controller: TextEditingController()),
                categorySelector(
                  context: context,
                  allCategories:allCategories,
                  selectedCategories: selectedCategories,

                  onCategoriesSelected: (newSelected) {
                    setState(() {
                      selectedCategories = newSelected;
                    });
                  },      ),
                infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
                // infoDropdownFormField(
                //   label: "الجنس",
                //   options: ["ذكر", "أنثى"],
                //   selectedValue: selectedGender,
                //   onChanged: (value) {
                //     setState(() {
                //       selectedGender = value;
                //     });
                //   },
                // ),

              ],
              primaryButtonText: ConstStrings.Confirmation,
              primaryButtonIcon: Icons.check,
              primaryButtonAction: () {},
              secondaryButtonText: ConstStrings.Ignore,
              secondaryButtonIcon: Icons.undo,
              secondaryButtonAction: () => Navigator.pop(context));




        }
        else if (value == ConstStrings.SummerShoes) {
          showCustomDialog(
              context: context,
              title: ConstStrings.DistributionSummerShoes,
              contentBuilder: (setStateDialog)=> [
                infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
                // inputField(label: "عدد الأطفال", controller: TextEditingController()),
                categorySelector(
                  context: context,
                  allCategories:allCategories,
                  selectedCategories: selectedCategories,

                  onCategoriesSelected: (newSelected) {
                    setState(() {
                      selectedCategories = newSelected;
                    });
                  },      ),
                infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
                // infoDropdownFormField(
                //   label: "الجنس",
                //   options: ["ذكر", "أنثى"],
                //   selectedValue: selectedGender,
                //   onChanged: (value) {
                //     setState(() {
                //       selectedGender = value;
                //     });
                //   },
                // ),

              ],
              primaryButtonText: ConstStrings.Confirmation,
              primaryButtonIcon: Icons.check,
              primaryButtonAction: () {},
              secondaryButtonText: ConstStrings.Ignore,
              secondaryButtonIcon: Icons.undo,
              secondaryButtonAction: () => Navigator.pop(context));



        }
        else if (value == ConstStrings.WinterShoes) {
          showCustomDialog(
              context: context,
              title: ConstStrings.DistributionWinterShoes,
              contentBuilder: (setStateDialog)=> [
                infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
                // inputField(label: "عدد الأطفال", controller: TextEditingController()),
                categorySelector(
                  context: context,
                  allCategories:allCategories,
                  selectedCategories: selectedCategories,

                  onCategoriesSelected: (newSelected) {
                    setState(() {
                      selectedCategories = newSelected;
                    });
                  },      ),
                infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),


              ],
              primaryButtonText: ConstStrings.Confirmation,
              primaryButtonIcon: Icons.check,
              primaryButtonAction: () {},
              secondaryButtonText: ConstStrings.Ignore,
              secondaryButtonIcon: Icons.undo,
              secondaryButtonAction: () => Navigator.pop(context));



        }
        else if (value == ConstStrings.Stationery) {
          showCustomDialog(
              context: context,
              title: ConstStrings.DistributionStationery,
              contentBuilder: (setStateDialog)=> [
                infoDisplay(label: ConstStrings.NumberOfAvailableBags, value: "400"),
                // inputField(label: "عدد الأطفال", controller: TextEditingController()),
                categorySelector(
                  context: context,
                  allCategories:allCategories,
                  selectedCategories: selectedCategories,

                  onCategoriesSelected: (newSelected) {
                    setState(() {
                      selectedCategories = newSelected;
                    });
                  },      ),
                infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
                // infoDropdownFormField(
                //   label: "الجنس",
                //   options: ["ذكر", "أنثى"],
                //   selectedValue: selectedGender,
                //   onChanged: (value) {
                //     setState(() {
                //       selectedGender = value;
                //     });
                //   },
                // ),

              ],
              primaryButtonText: 'التالي',
              primaryButtonIcon: Icons.arrow_forward,
              primaryButtonAction: () {
                List<Map<String, dynamic>> gradeItems = [
                  {"grade": "الأول", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الثاني", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الثالث", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الرابع", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الخامس", "students": 40, "bags": 40, "selected": false},
                  {"grade": "السادس", "students": 40, "bags": 40, "selected": false},
                  {"grade": "السابع", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الثالث", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الرابع", "students": 40, "bags": 40, "selected": false},
                  {"grade": "الخامس", "students": 40, "bags": 40, "selected": false},
                  {"grade": "السادس", "students": 40, "bags": 40, "selected": false},

                ];

                showCustomDialog(
                  context: context,
                  title: 'القرطاسية',
                  primaryButtonText: ConstStrings.Confirmation,
                  primaryButtonIcon: Icons.check,
                  primaryButtonAction: () {
                    final selectedGrades = gradeItems
                        .where((element) => element['selected'] == true)
                        .toList();

                    print("المختارات: $selectedGrades"); // 🟡 استبدله بطلب API
                    Navigator.pop(context);
                  },
                  secondaryButtonText: 'السابق',
                  secondaryButtonIcon: Icons.arrow_back,
                  secondaryButtonAction: () {
                    Navigator.pop(context);
                  },
                  // // contentBuilder: (setStateDialog) => [
                  // //   Row(
                  // //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  // //     children: const [
                  // //       Text('الصف', style: TextStyle(fontWeight: FontWeight.bold)),
                  // //       Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold)),
                  // //       Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold)),
                  // //
                  // //     ],
                  // //   ),
                  // //   const Divider(color: Colors.teal),
                  // //   const SizedBox(height: 10),
                  // //   ...gradeItems.map((item) {
                  // //     return Padding(
                  // //       padding: const EdgeInsets.symmetric(vertical: 6.0),
                  // //       child: Row(
                  // //         children: [
                  // //
                  // //           Expanded(
                  // //             flex: 1,
                  // //             child: Text(item['grade'], textAlign: TextAlign.center),
                  // //           ),
                  // //           Expanded(
                  // //             flex: 2,
                  // //             child: Text("${item['bags']}", textAlign: TextAlign.center),
                  // //           ),
                  // //           Expanded(
                  // //             flex: 2,
                  // //             child: Text("${item['students']}", textAlign: TextAlign.center),
                  // //           ),
                  // //           Checkbox(
                  // //             value: item['selected'],
                  // //             onChanged: (value) {
                  // //               setStateDialog(() {
                  // //                 item['selected'] = value;
                  // //               });
                  // //             },
                  // //           ),
                  // //         ],
                  // //       ),
                  // //     );
                  // //   }).toList(),
                  // // ],
                  //   contentBuilder: (setStateDialog) => [
                  //     Container(
                  //       decoration: BoxDecoration(
                  //         border: Border.all(color: Colors.teal.shade300),
                  //         borderRadius: BorderRadius.circular(8),
                  //       ),
                  //       child: Column(
                  //         children: [
                  //           // ✅ رأس الجدول
                  //           Container(
                  //             padding: const EdgeInsets.symmetric(vertical: 12),
                  //             decoration: BoxDecoration(
                  //               color: Colors.teal.shade50,
                  //               border: Border(
                  //                 bottom: BorderSide(color: Colors.teal.shade200),
                  //               ),
                  //             ),
                  //             child: Row(
                  //               children: const [
                  //                 Expanded(
                  //                   flex: 2,
                  //                   child: Center(
                  //                     child: Text('الصف', style: TextStyle(fontWeight: FontWeight.bold)),
                  //                   ),
                  //                 ),
                  //                 Expanded(
                  //                   flex: 2,
                  //                   child: Center(
                  //                     child: Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold)),
                  //                   ),
                  //                 ),
                  //                 Expanded(
                  //                   flex: 2,
                  //                   child: Center(
                  //                     child: Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold)),
                  //                   ),
                  //                 ),
                  //                 Expanded(
                  //                   flex: 1,
                  //                   child: Center(
                  //                     child: Text('اختيار', style: TextStyle(fontWeight: FontWeight.bold)),
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //
                  //           // ✅ صفوف الجدول
                  //           ...gradeItems.map((item) {
                  //             return Container(
                  //               decoration: BoxDecoration(
                  //                 border: Border(
                  //                   bottom: BorderSide(color: Colors.grey.shade200),
                  //                 ),
                  //               ),
                  //               child: Padding(
                  //                 padding: const EdgeInsets.symmetric(vertical: 10),
                  //                 child: Row(
                  //                   children: [
                  //                     Expanded(
                  //                       flex: 2,
                  //                       child: Center(
                  //                         child: Text(
                  //                           item['grade'],
                  //                           style: const TextStyle(fontSize: 14),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                     Expanded(
                  //                       flex: 2,
                  //                       child: Center(
                  //                         child: Text(
                  //                           "${item['students']}",
                  //                           style: const TextStyle(fontSize: 14),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                     Expanded(
                  //                       flex: 2,
                  //                       child: Center(
                  //                         child: Text(
                  //                           "${item['bags']}",
                  //                           style: const TextStyle(fontSize: 14),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                     Expanded(
                  //                       flex: 1,
                  //                       child: Center(
                  //                         child: Checkbox(
                  //                           value: item['selected'],
                  //                           onChanged: (value) {
                  //                             setStateDialog(() {
                  //                               item['selected'] = value;
                  //                             });
                  //                           },
                  //                         ),
                  //                       ),
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),
                  //             );
                  //           }).toList(),
                  //         ],
                  //       ),
                  //     ),
                  //   ]
                    contentBuilder: (setStateDialog) => [
                      const SizedBox(height: 6),
                      Text(
                        "يرجى اختيار الصف الدراسي المراد توزيع القرطاسية له بحيث يتوافق عدد الطلاب مع عدد الحقائب المتاحة  .",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: ConstColors.darkBlue),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min, // ✅ مهم حتى ما يصير conflict مع Expanded
                          children: [

                            // ✅ رأس الجدول (ثابت)
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: ConstColors.darkBlue,
                                border: Border(
                                  bottom: BorderSide(color: ConstColors.darkBlue),
                                ),
                              ),
                              child: Row(
                                children: const [
                                  Expanded(
                                    flex: 2,
                                    child: Center(child: Text('الصف', style: TextStyle(fontWeight: FontWeight.bold,
                                    color: ConstColors.white
                                    ),)),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Center(child: Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold,
                                        color: ConstColors.white))),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Center(child: Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold,
                                        color: ConstColors.white))),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Center(child: Text('اختيار', style: TextStyle(fontWeight: FontWeight.bold,
                                        color: ConstColors.white))),
                                  ),
                                ],
                              ),
                            ),

                            // ✅ جدول العناصر بسكرول داخلي وارتفاع محدد
                            SizedBox(
                              height: 360, // 🔸 حدّد ارتفاع مناسب حسب حجم الديالوغ
                              child: ListView.builder(
                                itemCount: gradeItems.length,
                                itemBuilder: (context, index) {
                                  final item = gradeItems[index];
                                  return Container(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(color: Colors.grey.shade200),
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text(item['grade'], style: const TextStyle(fontSize: 14)),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text("${item['students']}", style: const TextStyle(fontSize: 14)),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text("${item['bags']}", style: const TextStyle(fontSize: 14)),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Center(
                                              child: Checkbox(
                                                value: item['selected'],
                                                onChanged: (value) {
                                                  setStateDialog(() {
                                                    item['selected'] = value;
                                                  });
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ]

                );

              },
              secondaryButtonText: ConstStrings.Ignore,
              secondaryButtonIcon: Icons.undo,
              secondaryButtonAction: () => Navigator.pop(context));




        }
        else if (value == ConstStrings.Other) {
          showCustomDialog(
              context: context,
              title: 'توزيع منوع',
              contentBuilder: (setStateDialog)=> [
                inputField(label: ConstStrings.NameOfDistribution, controller: TextEditingController()),
                categorySelector(
                  context: context,
                  allCategories:allCategories,
                  selectedCategories: selectedCategories,

                  onCategoriesSelected: (newSelected) {
                    setState(() {
                      selectedCategories = newSelected;
                    });
                  },      ),
                inputField(label: ConstStrings.correspondingValueForDistribution, controller: TextEditingController()),


              ],
              primaryButtonText: ConstStrings.Confirmation,
              primaryButtonIcon: Icons.check,
              primaryButtonAction: () {},
              secondaryButtonText: ConstStrings.Ignore,
              secondaryButtonIcon: Icons.undo,
              secondaryButtonAction: () => Navigator.pop(context));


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
                labeledText(ConstStrings.Provider, "محمد أحمد"),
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
                // Navigat_To(context,SponsorshipAdminFamilyInformationScreen());
                Navigat_To(context,SponsorshipAdminChildInformationScreen());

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
