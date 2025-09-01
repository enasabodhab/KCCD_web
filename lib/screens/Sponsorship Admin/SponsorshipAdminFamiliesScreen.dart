import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/component/card_component.dart';
import 'package:kccd_web/constant/strings.dart';

import '../../Save_thing.dart';
import '../../bloc/GetAllFamilies cubit/GetAllFamilies_cubit.dart';
import '../../bloc/GetAllFamilies cubit/GetAllFamilies_state.dart';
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

  // 🟡 خريطة الحالات: ما يظهر في الواجهة مقابل ما يُرسل للـ API
  final Map<String, String?> statusOptions = {
    'الكل': null,
    'أبناء الشهداء':  'أبناء الشهداء',
    'أبناء يتامى': 'أبناء يتامى',
    'أبناء لأب مريض':  'أبناء لأب مريض',
    'أبناء لأب فقير': 'أبناء لأب فقير',
    'أبناء لأم مطلقة': 'أبناء لأم مطلقة',
    'مرفوض': 'مرفوض',

  };

  String selectedStatusKey = 'الكل';
  String? selectedChildrenCount; // ⬅️ جديد
  final List<String> childrenCountOptions = [
    'الكل',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10'
  ];

  // @override
  // void initState() {
  //   super.initState();
  //   Future.delayed(Duration.zero, () {
  //     // _filter();
  //     GetAllFamiliesCubit.get(context).getAllFamilies();
  //
  //   });
  // }
  @override
  void initState() {
    super.initState();

    // القيم الافتراضية
    selectedStatusKey = 'الكل';
    selectedChildrenCount = 'الكل';

    Future.delayed(Duration.zero, () {
      _resetFilters(); // جلب البيانات بدون فلاتر أول مرة
    });
  }

  // void _filter() {
  //   // GetCheckListCubit.get(context).getCheckList(
  //   //   ClassificationSnapshot: statusOptions[selectedStatusKey],
  //   // );
  //   String? childrenCount = selectedChildrenCount == 'الكل' ? null : selectedChildrenCount;
  //   if (selectedStatusKey == 'الكل') {
  //     GetAllFamiliesCubit.get(context).getAllFamilies();
  //   } else {
  //     GetAllFamiliesCubit.get(context).getAllFamilies(
  //       ClassificationSnapshot: statusOptions[selectedStatusKey],
  //       NumberOfChildren: childrenCount != null ? int.parse(childrenCount) : null,
  //
  //     );
  //   }
  // }
  void _filter() {
    // إذا كان "الكل" محدد في أي من الفلاتر، نرسل null للـ API
    String? classificationFilter = selectedStatusKey == 'الكل'
        ? null
        : statusOptions[selectedStatusKey];

    int? childrenCountFilter = selectedChildrenCount == 'الكل'
        ? null
        : (selectedChildrenCount != null ? int.parse(selectedChildrenCount!) : null);

    GetAllFamiliesCubit.get(context).getAllFamilies(
      ClassificationSnapshot: classificationFilter,
      NumberOfChildren: childrenCountFilter,
    );
  }
  void _resetFilters() {
    // استدعاء API بدون أي فلاتر
    GetAllFamiliesCubit.get(context).getAllFamilies();
  }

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


// //   Widget buildHeader(buttonHeight,buttonWidth,fontSize){
// // return   Row(
// //   children: [
// //     Expanded(
// //       child: SizedBox(
// //         height: 40,
// //         child: SingleChildScrollView(
// //           scrollDirection: Axis.horizontal,
// //           child:   Row(
// //             children: [
// //               PopupMenuButton<String>(
// //                 tooltip: "فلترة الحالة",
// //                 onSelected: (String newKey) {
// //                   setState(() {
// //                     selectedStatusKey = newKey;
// //                   });
// //                   _filter();
// //                 },
// //                 itemBuilder: (BuildContext context) {
// //                   return statusOptions.keys.map((key) {
// //                     return PopupMenuItem<String>(
// //                       value: key,
// //                       child: Text(key),
// //                     );
// //                   }).toList();
// //                 },
// //                 child: Container(
// //                   padding:
// //                   const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey[200],
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: Row(
// //                     mainAxisSize: MainAxisSize.min,
// //                     children: [
// //                       const Icon(Icons.filter_list, color: ConstColors.orange),
// //                       const SizedBox(width: 8),
// //                       Text(
// //                         selectedStatusKey,
// //                         style: const TextStyle(color: Colors.black),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     ),
// //
// //     SizedBox(width: 10),
// //
// //     PopupMenuButton<String>(
// //       tooltip: ConstStrings.Distribution,
// //       onSelected: (value) {
// //         if (value == ConstStrings.Summer_outfit) {
// //
// //     showCustomDialog(
// //       contentBuilder: (setStateDialog)=> [
// //         infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
// //         // inputField(label: "عدد الأطفال", controller: TextEditingController()),
// //         categorySelector(
// //           context: context,
// //           allCategories:allCategories,
// //           selectedCategories: selectedCategories,
// //
// //           onCategoriesSelected: (newSelected) {
// //             setState(() {
// //               selectedCategories = newSelected;
// //             });
// //           },      ),
// //         infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
// //         // infoDropdownFormField(
// //         //   label: "الجنس",
// //         //   options: ["ذكر", "أنثى"],
// //         //   selectedValue: selectedGender,
// //         //   onChanged: (value) {
// //         //     setState(() {
// //         //       selectedGender = value;
// //         //     });
// //         //   },
// //         // ),
// //
// //       ],
// //           context: context,
// //           title: ConstStrings.Distribution_summer_clothing,
// //     primaryButtonText: ConstStrings.Confirmation,
// //     primaryButtonIcon: Icons.check,
// //     primaryButtonAction: () {},
// //     secondaryButtonText: ConstStrings.Ignore,
// //     secondaryButtonIcon: Icons.undo,
// //     secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //
// //         }
// //         else if (value == ConstStrings.WinterClothes) {
// //           showCustomDialog(
// //               context: context,
// //               title: ConstStrings.DistributionWinterClothing,
// //               contentBuilder: (setStateDialog)=> [
// //                 infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
// //                 // inputField(label: "عدد الأطفال", controller: TextEditingController()),
// //                 categorySelector(
// //                   context: context,
// //                   allCategories:allCategories,
// //                   selectedCategories: selectedCategories,
// //
// //                   onCategoriesSelected: (newSelected) {
// //                     setState(() {
// //                       selectedCategories = newSelected;
// //                     });
// //                   },      ),
// //                 infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
// //                 // infoDropdownFormField(
// //                 //   label: "الجنس",
// //                 //   options: ["ذكر", "أنثى"],
// //                 //   selectedValue: selectedGender,
// //                 //   onChanged: (value) {
// //                 //     setState(() {
// //                 //       selectedGender = value;
// //                 //     });
// //                 //   },
// //                 // ),
// //
// //               ],
// //               primaryButtonText: ConstStrings.Confirmation,
// //               primaryButtonIcon: Icons.check,
// //               primaryButtonAction: () {},
// //               secondaryButtonText: ConstStrings.Ignore,
// //               secondaryButtonIcon: Icons.undo,
// //               secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //
// //
// //         }
// //         else if (value == ConstStrings.SummerShoes) {
// //           showCustomDialog(
// //               context: context,
// //               title: ConstStrings.DistributionSummerShoes,
// //               contentBuilder: (setStateDialog)=> [
// //                 infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
// //                 // inputField(label: "عدد الأطفال", controller: TextEditingController()),
// //                 categorySelector(
// //                   context: context,
// //                   allCategories:allCategories,
// //                   selectedCategories: selectedCategories,
// //
// //                   onCategoriesSelected: (newSelected) {
// //                     setState(() {
// //                       selectedCategories = newSelected;
// //                     });
// //                   },      ),
// //                 infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
// //                 // infoDropdownFormField(
// //                 //   label: "الجنس",
// //                 //   options: ["ذكر", "أنثى"],
// //                 //   selectedValue: selectedGender,
// //                 //   onChanged: (value) {
// //                 //     setState(() {
// //                 //       selectedGender = value;
// //                 //     });
// //                 //   },
// //                 // ),
// //
// //               ],
// //               primaryButtonText: ConstStrings.Confirmation,
// //               primaryButtonIcon: Icons.check,
// //               primaryButtonAction: () {},
// //               secondaryButtonText: ConstStrings.Ignore,
// //               secondaryButtonIcon: Icons.undo,
// //               secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //
// //         }
// //         else if (value == ConstStrings.WinterShoes) {
// //           showCustomDialog(
// //               context: context,
// //               title: ConstStrings.DistributionWinterShoes,
// //               contentBuilder: (setStateDialog)=> [
// //                 infoDisplay(label: ConstStrings.NumberOfAvailableCoupons, value: "400"),
// //                 // inputField(label: "عدد الأطفال", controller: TextEditingController()),
// //                 categorySelector(
// //                   context: context,
// //                   allCategories:allCategories,
// //                   selectedCategories: selectedCategories,
// //
// //                   onCategoriesSelected: (newSelected) {
// //                     setState(() {
// //                       selectedCategories = newSelected;
// //                     });
// //                   },      ),
// //                 infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
// //
// //
// //               ],
// //               primaryButtonText: ConstStrings.Confirmation,
// //               primaryButtonIcon: Icons.check,
// //               primaryButtonAction: () {},
// //               secondaryButtonText: ConstStrings.Ignore,
// //               secondaryButtonIcon: Icons.undo,
// //               secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //
// //         }
// //         else if (value == ConstStrings.Stationery) {
// //           showCustomDialog(
// //               context: context,
// //               title: ConstStrings.DistributionStationery,
// //               contentBuilder: (setStateDialog)=> [
// //                 infoDisplay(label: ConstStrings.NumberOfAvailableBags, value: "400"),
// //                 // inputField(label: "عدد الأطفال", controller: TextEditingController()),
// //                 categorySelector(
// //                   context: context,
// //                   allCategories:allCategories,
// //                   selectedCategories: selectedCategories,
// //
// //                   onCategoriesSelected: (newSelected) {
// //                     setState(() {
// //                       selectedCategories = newSelected;
// //                     });
// //                   },      ),
// //                 infoDisplay(label:ConstStrings.TotalNumberOfBeneficiaries, value: "20000"),
// //                 // infoDropdownFormField(
// //                 //   label: "الجنس",
// //                 //   options: ["ذكر", "أنثى"],
// //                 //   selectedValue: selectedGender,
// //                 //   onChanged: (value) {
// //                 //     setState(() {
// //                 //       selectedGender = value;
// //                 //     });
// //                 //   },
// //                 // ),
// //
// //               ],
// //               primaryButtonText: 'التالي',
// //               primaryButtonIcon: Icons.arrow_forward,
// //               primaryButtonAction: () {
// //                 List<Map<String, dynamic>> gradeItems = [
// //                   {"grade": "الأول", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الثاني", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الثالث", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الرابع", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الخامس", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "السادس", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "السابع", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الثالث", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الرابع", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "الخامس", "students": 40, "bags": 40, "selected": false},
// //                   {"grade": "السادس", "students": 40, "bags": 40, "selected": false},
// //
// //                 ];
// //
// //                 showCustomDialog(
// //                   context: context,
// //                   title: 'القرطاسية',
// //                   primaryButtonText: ConstStrings.Confirmation,
// //                   primaryButtonIcon: Icons.check,
// //                   primaryButtonAction: () {
// //                     final selectedGrades = gradeItems
// //                         .where((element) => element['selected'] == true)
// //                         .toList();
// //
// //                     print("المختارات: $selectedGrades"); // 🟡 استبدله بطلب API
// //                     Navigator.pop(context);
// //                   },
// //                   secondaryButtonText: 'السابق',
// //                   secondaryButtonIcon: Icons.arrow_back,
// //                   secondaryButtonAction: () {
// //                     Navigator.pop(context);
// //                   },
// //                   // // contentBuilder: (setStateDialog) => [
// //                   // //   Row(
// //                   // //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   // //     children: const [
// //                   // //       Text('الصف', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   // //       Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   // //       Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   // //
// //                   // //     ],
// //                   // //   ),
// //                   // //   const Divider(color: Colors.teal),
// //                   // //   const SizedBox(height: 10),
// //                   // //   ...gradeItems.map((item) {
// //                   // //     return Padding(
// //                   // //       padding: const EdgeInsets.symmetric(vertical: 6.0),
// //                   // //       child: Row(
// //                   // //         children: [
// //                   // //
// //                   // //           Expanded(
// //                   // //             flex: 1,
// //                   // //             child: Text(item['grade'], textAlign: TextAlign.center),
// //                   // //           ),
// //                   // //           Expanded(
// //                   // //             flex: 2,
// //                   // //             child: Text("${item['bags']}", textAlign: TextAlign.center),
// //                   // //           ),
// //                   // //           Expanded(
// //                   // //             flex: 2,
// //                   // //             child: Text("${item['students']}", textAlign: TextAlign.center),
// //                   // //           ),
// //                   // //           Checkbox(
// //                   // //             value: item['selected'],
// //                   // //             onChanged: (value) {
// //                   // //               setStateDialog(() {
// //                   // //                 item['selected'] = value;
// //                   // //               });
// //                   // //             },
// //                   // //           ),
// //                   // //         ],
// //                   // //       ),
// //                   // //     );
// //                   // //   }).toList(),
// //                   // // ],
// //                   //   contentBuilder: (setStateDialog) => [
// //                   //     Container(
// //                   //       decoration: BoxDecoration(
// //                   //         border: Border.all(color: Colors.teal.shade300),
// //                   //         borderRadius: BorderRadius.circular(8),
// //                   //       ),
// //                   //       child: Column(
// //                   //         children: [
// //                   //           // ✅ رأس الجدول
// //                   //           Container(
// //                   //             padding: const EdgeInsets.symmetric(vertical: 12),
// //                   //             decoration: BoxDecoration(
// //                   //               color: Colors.teal.shade50,
// //                   //               border: Border(
// //                   //                 bottom: BorderSide(color: Colors.teal.shade200),
// //                   //               ),
// //                   //             ),
// //                   //             child: Row(
// //                   //               children: const [
// //                   //                 Expanded(
// //                   //                   flex: 2,
// //                   //                   child: Center(
// //                   //                     child: Text('الصف', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   //                   ),
// //                   //                 ),
// //                   //                 Expanded(
// //                   //                   flex: 2,
// //                   //                   child: Center(
// //                   //                     child: Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   //                   ),
// //                   //                 ),
// //                   //                 Expanded(
// //                   //                   flex: 2,
// //                   //                   child: Center(
// //                   //                     child: Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   //                   ),
// //                   //                 ),
// //                   //                 Expanded(
// //                   //                   flex: 1,
// //                   //                   child: Center(
// //                   //                     child: Text('اختيار', style: TextStyle(fontWeight: FontWeight.bold)),
// //                   //                   ),
// //                   //                 ),
// //                   //               ],
// //                   //             ),
// //                   //           ),
// //                   //
// //                   //           // ✅ صفوف الجدول
// //                   //           ...gradeItems.map((item) {
// //                   //             return Container(
// //                   //               decoration: BoxDecoration(
// //                   //                 border: Border(
// //                   //                   bottom: BorderSide(color: Colors.grey.shade200),
// //                   //                 ),
// //                   //               ),
// //                   //               child: Padding(
// //                   //                 padding: const EdgeInsets.symmetric(vertical: 10),
// //                   //                 child: Row(
// //                   //                   children: [
// //                   //                     Expanded(
// //                   //                       flex: 2,
// //                   //                       child: Center(
// //                   //                         child: Text(
// //                   //                           item['grade'],
// //                   //                           style: const TextStyle(fontSize: 14),
// //                   //                         ),
// //                   //                       ),
// //                   //                     ),
// //                   //                     Expanded(
// //                   //                       flex: 2,
// //                   //                       child: Center(
// //                   //                         child: Text(
// //                   //                           "${item['students']}",
// //                   //                           style: const TextStyle(fontSize: 14),
// //                   //                         ),
// //                   //                       ),
// //                   //                     ),
// //                   //                     Expanded(
// //                   //                       flex: 2,
// //                   //                       child: Center(
// //                   //                         child: Text(
// //                   //                           "${item['bags']}",
// //                   //                           style: const TextStyle(fontSize: 14),
// //                   //                         ),
// //                   //                       ),
// //                   //                     ),
// //                   //                     Expanded(
// //                   //                       flex: 1,
// //                   //                       child: Center(
// //                   //                         child: Checkbox(
// //                   //                           value: item['selected'],
// //                   //                           onChanged: (value) {
// //                   //                             setStateDialog(() {
// //                   //                               item['selected'] = value;
// //                   //                             });
// //                   //                           },
// //                   //                         ),
// //                   //                       ),
// //                   //                     ),
// //                   //                   ],
// //                   //                 ),
// //                   //               ),
// //                   //             );
// //                   //           }).toList(),
// //                   //         ],
// //                   //       ),
// //                   //     ),
// //                   //   ]
// //                     contentBuilder: (setStateDialog) => [
// //                       const SizedBox(height: 6),
// //                       Text(
// //                         "يرجى اختيار الصف الدراسي المراد توزيع القرطاسية له بحيث يتوافق عدد الطلاب مع عدد الحقائب المتاحة  .",
// //                         style: TextStyle(color: Colors.grey[600]),
// //                       ),
// //                       const SizedBox(height: 20),
// //                       Container(
// //                         decoration: BoxDecoration(
// //                           border: Border.all(color: ConstColors.darkBlue),
// //                           borderRadius: BorderRadius.circular(8),
// //                         ),
// //                         child: Column(
// //                           mainAxisSize: MainAxisSize.min, // ✅ مهم حتى ما يصير conflict مع Expanded
// //                           children: [
// //
// //                             // ✅ رأس الجدول (ثابت)
// //                             Container(
// //                               padding: const EdgeInsets.symmetric(vertical: 12),
// //                               decoration: BoxDecoration(
// //                                 color: ConstColors.darkBlue,
// //                                 border: Border(
// //                                   bottom: BorderSide(color: ConstColors.darkBlue),
// //                                 ),
// //                               ),
// //                               child: Row(
// //                                 children: const [
// //                                   Expanded(
// //                                     flex: 2,
// //                                     child: Center(child: Text('الصف', style: TextStyle(fontWeight: FontWeight.bold,
// //                                     color: ConstColors.white
// //                                     ),)),
// //                                   ),
// //                                   Expanded(
// //                                     flex: 2,
// //                                     child: Center(child: Text('عدد الطلاب', style: TextStyle(fontWeight: FontWeight.bold,
// //                                         color: ConstColors.white))),
// //                                   ),
// //                                   Expanded(
// //                                     flex: 2,
// //                                     child: Center(child: Text('عدد الحقائب المتاحة', style: TextStyle(fontWeight: FontWeight.bold,
// //                                         color: ConstColors.white))),
// //                                   ),
// //                                   Expanded(
// //                                     flex: 1,
// //                                     child: Center(child: Text('اختيار', style: TextStyle(fontWeight: FontWeight.bold,
// //                                         color: ConstColors.white))),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //
// //                             // ✅ جدول العناصر بسكرول داخلي وارتفاع محدد
// //                             SizedBox(
// //                               height: 360, // 🔸 حدّد ارتفاع مناسب حسب حجم الديالوغ
// //                               child: ListView.builder(
// //                                 itemCount: gradeItems.length,
// //                                 itemBuilder: (context, index) {
// //                                   final item = gradeItems[index];
// //                                   return Container(
// //                                     decoration: BoxDecoration(
// //                                       border: Border(
// //                                         bottom: BorderSide(color: Colors.grey.shade200),
// //                                       ),
// //                                     ),
// //                                     child: Padding(
// //                                       padding: const EdgeInsets.symmetric(vertical: 10),
// //                                       child: Row(
// //                                         children: [
// //                                           Expanded(
// //                                             flex: 2,
// //                                             child: Center(
// //                                               child: Text(item['grade'], style: const TextStyle(fontSize: 14)),
// //                                             ),
// //                                           ),
// //                                           Expanded(
// //                                             flex: 2,
// //                                             child: Center(
// //                                               child: Text("${item['students']}", style: const TextStyle(fontSize: 14)),
// //                                             ),
// //                                           ),
// //                                           Expanded(
// //                                             flex: 2,
// //                                             child: Center(
// //                                               child: Text("${item['bags']}", style: const TextStyle(fontSize: 14)),
// //                                             ),
// //                                           ),
// //                                           Expanded(
// //                                             flex: 1,
// //                                             child: Center(
// //                                               child: Checkbox(
// //                                                 value: item['selected'],
// //                                                 onChanged: (value) {
// //                                                   setStateDialog(() {
// //                                                     item['selected'] = value;
// //                                                   });
// //                                                 },
// //                                               ),
// //                                             ),
// //                                           ),
// //                                         ],
// //                                       ),
// //                                     ),
// //                                   );
// //                                 },
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ]
// //
// //                 );
// //
// //               },
// //               secondaryButtonText: ConstStrings.Ignore,
// //               secondaryButtonIcon: Icons.undo,
// //               secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //
// //
// //         }
// //         else if (value == ConstStrings.Other) {
// //           showCustomDialog(
// //               context: context,
// //               title: 'توزيع منوع',
// //               contentBuilder: (setStateDialog)=> [
// //                 inputField(label: ConstStrings.NameOfDistribution, controller: TextEditingController()),
// //                 categorySelector(
// //                   context: context,
// //                   allCategories:allCategories,
// //                   selectedCategories: selectedCategories,
// //
// //                   onCategoriesSelected: (newSelected) {
// //                     setState(() {
// //                       selectedCategories = newSelected;
// //                     });
// //                   },      ),
// //                 inputField(label: ConstStrings.correspondingValueForDistribution, controller: TextEditingController()),
// //
// //
// //               ],
// //               primaryButtonText: ConstStrings.Confirmation,
// //               primaryButtonIcon: Icons.check,
// //               primaryButtonAction: () {},
// //               secondaryButtonText: ConstStrings.Ignore,
// //               secondaryButtonIcon: Icons.undo,
// //               secondaryButtonAction: () => Navigator.pop(context));
// //
// //
// //         };
// //       },
// //       icon: Icon(
// //         Icons.add,
// //         size: 30,
// //         color:ConstColors.darkBlue,
// //       ),
// //       itemBuilder: (BuildContext context) => [
// //         PopupMenuItem(
// //           value: ConstStrings.Summer_outfit,
// //           child: Text(ConstStrings.Summer_outfit),
// //         ),
// //         PopupMenuItem(
// //           value: ConstStrings.WinterClothes,
// //           child: Text(ConstStrings.WinterClothes),
// //         ),
// //         PopupMenuItem(
// //           value: ConstStrings.SummerShoes,
// //           child: Text(ConstStrings.SummerShoes),
// //         ),
// //         PopupMenuItem(
// //           value:ConstStrings.WinterShoes,
// //           child: Text(ConstStrings.WinterShoes),
// //         ),
// //         PopupMenuItem(
// //           value: ConstStrings.Stationery,
// //           child: Text(ConstStrings.Stationery),
// //         ),
// //         PopupMenuItem(
// //           value:ConstStrings.Other,
// //           child: Text(ConstStrings.Other),
// //         ),
// //       ],
// //     )
// //
// //   ],
// // );
// //
// //   }
//   Widget buildHeader(buttonHeight, buttonWidth, fontSize) {
//     return Row(
//       children: [
//         // Dropdown التصنيف (الحالي)
//         PopupMenuButton<String>(
//           tooltip: "فلترة التصنيف",
//           onSelected: (String newKey) {
//             setState(() {
//               selectedStatusKey = newKey;
//             });
//             _filter();
//           },
//           itemBuilder: (BuildContext context) {
//             return statusOptions.keys.map((key) {
//               return PopupMenuItem<String>(
//                 value: key,
//                 child: Text(key),
//               );
//             }).toList();
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(Icons.category, color: ConstColors.orange),
//                 const SizedBox(width: 8),
//                 Text(
//                   selectedStatusKey,
//                   style: const TextStyle(color: Colors.black),
//                 ),
//               ],
//             ),
//           ),
//         ),
//
//         const SizedBox(width: 10),
//
//         // ⬇️ Dropdown جديد لعدد الأطفال
//         PopupMenuButton<String>(
//           tooltip: "فلترة عدد الأطفال",
//           onSelected: (String newValue) {
//             setState(() {
//               selectedChildrenCount = newValue;
//             });
//             _filter();
//           },
//           itemBuilder: (BuildContext context) {
//             return childrenCountOptions.map((count) {
//               return PopupMenuItem<String>(
//                 value: count,
//                 child: Text(count == 'الكل' ? 'الكل' : '$count أطفال'),
//               );
//             }).toList();
//           },
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.grey[200],
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Icon(Icons.child_care, color: ConstColors.orange),
//                 const SizedBox(width: 8),
//                 Text(
//                   selectedChildrenCount ?? 'عدد الأطفال',
//                   style: const TextStyle(color: Colors.black),
//                 ),
//               ],
//             ),
//           ),
//         ),
//
//         const SizedBox(width: 10),
//
//         // ⬇️ زر إعادة التعيين (اختياري)
//         IconButton(
//           icon: const Icon(Icons.refresh, color: ConstColors.orange),
//           tooltip: "إعادة التعيين",
//           onPressed: () {
//             setState(() {
//               selectedStatusKey = 'الكل';
//               selectedChildrenCount = null;
//             });
//             _filter();
//           },
//         ),
//       ],
//     );
//   }
  Widget buildHeader(buttonHeight, buttonWidth, fontSize) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // ⬇️ زر الكل الجديد
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                setState(() {
                  selectedStatusKey = 'الكل';
                  selectedChildrenCount = 'الكل';
                  searchController.clear();
                });
                _resetFilters(); // استدعاء دالة الإعادة
              },
              icon: const Icon(Icons.refresh),
              label: const Text('الكل'),
            ),

            const SizedBox(width: 10),

            // Dropdown التصنيف
            PopupMenuButton<String>(
              tooltip: "فلترة التصنيف",
              onSelected: (String newKey) {
                setState(() {
                  selectedStatusKey = newKey;
                });
                _filter();
              },
              itemBuilder: (BuildContext context) {
                return statusOptions.keys.map((key) {
                  return PopupMenuItem<String>(
                    value: key,
                    child: Text(key),
                  );
                }).toList();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.category, color: ConstColors.orange),
                    const SizedBox(width: 8),
                    Text(
                      selectedStatusKey,
                      style: const TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Dropdown عدد الأطفال
            PopupMenuButton<String>(
              tooltip: "فلترة عدد الأطفال",
              onSelected: (String newValue) {
                setState(() {
                  selectedChildrenCount = newValue;
                });
                _filter();
              },
              itemBuilder: (BuildContext context) {
                return childrenCountOptions.map((count) {
                  return PopupMenuItem<String>(
                    value: count,
                    child: Text(count == 'الكل' ? 'الكل' : '$count أطفال'),
                  );
                }).toList();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.child_care, color: ConstColors.orange),
                    const SizedBox(width: 8),
                    Text(
                      selectedChildrenCount ?? 'عدد الأطفال',
                      style: const TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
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
    return Expanded(
      child: BlocBuilder<GetAllFamiliesCubit, GetAllFamiliesState>(
        builder: (context, state) {
          return ConditionalBuilder(
            condition: state is GetAllFamiliesSuccessState,
            builder: (context) {
              final cubit = GetAllFamiliesCubit.get(context);
              final list = cubit.getAllFamiliesModel!.data;

              if (list.isEmpty) {
                return const Center(child: Text("لا يوجد عائلات"));
              }

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(

                    maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.2, // نسبة العرض إلى الارتفاع
                    mainAxisExtent: 200
                ),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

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
                              labeledText(ConstStrings.Guardian, item.trusteeName),
                              SizedBox(height: 7,),
                              labeledText(ConstStrings.relationshipOfGuardian, item.trusteeRelationshipType),
                              SizedBox(height: 7,),

                              labeledText(ConstStrings.NumberOfChildren,'${item.numberOfChildren }'),
                              SizedBox(height: 7,),
                              labeledText(ConstStrings.Classification, item.classification),
                              SizedBox(height: 7,),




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
                            saveThing.familyId=item.familyId;
                            Navigat_To(context, SponsorshipAdminFamilyInformationScreen());
                            // // افتح صفحة التفاصيل
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => SponsorshipAdminFamilyInformationScreen(
                            //       onBack: () {
                            //         GetCheckListCubit.get(context)
                            //             .getCheckList(ClassificationSnapshot: statusOptions[selectedStatusKey]);
                            //       },
                            //     ),
                            //   ),
                            // );
                          },
                          child: Text(ConstStrings.Details,
                            // style: TextStyle(color:ConstColors.orange),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
            },
            fallback: (context) {
              if (state is GetAllFamiliesLoadingState) {
                return const Center(
                    child:
                    CircularProgressIndicator(color: ConstColors.darkBlue));
              } else if (state is GetAllFamiliesErrorState) {
                return Center(child: Text("حدث خطأ: ${state.error}"));
              }
              return const SizedBox();
            },
          );
        } ,
      ),
    );

  }


}
