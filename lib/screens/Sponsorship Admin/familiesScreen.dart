import 'package:flutter/material.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
 import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';

class FamiliesScreen extends StatefulWidget {
  @override
  State<FamiliesScreen> createState() => _FamiliesScreenState();
}

class _FamiliesScreenState extends State<FamiliesScreen> {
  final TextEditingController searchController = TextEditingController();
  List<String> selectedCategories = [];
  List<String> allCategories = ["أبناء الشهداء","أبناء يتامى","أبناء لأم مطلقة","أبناء لأب مريض ","متفرقات"];


  final List<String> filters = [ "الكل"];

  final List<String> personTypes = ["عائلات","فرد","أمهات"];
  final List<String> SponsorshipType = ["المكفولين من الجمعية","المكفولين من جهات خارجية "];

  final List<String> FamilySize = ['1', '2', '3', '4', '5', '6'];
  final List<String> classification = ["أبناء الشهداء","أبناء يتامى","أبناء لأم مطلقة","أبناء لأب مريض ","متفرقات"];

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

          Row(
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
                          label: "الكل",
                          isSelected: selectedFilter == "الكل",
                          onTap: () {
                            setState(() {
                              selectedFilter = "الكل";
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
                          hint: ' نوع الكفالة ',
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
                          hint: ' التصنيف ',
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
                          hint: ' عدد الأفراد',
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
                          hint: ' النوع ',
                        ),

                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  print("الفلاتر المحددة: $selectedFilters - النوع: $selectedPersonType");
                },
                child: Text("تم",
                  style: TextStyle(fontSize: 16,
                  fontWeight:FontWeight.bold,
                  color: ConstColors.darkBlue ),
                ),
              ),
              SizedBox(width: 10),

              PopupMenuButton<String>(
                tooltip: 'توزيع',
                onSelected: (value) {
                  if (value == 'لباس صيفي') {
                    showCustomDialog(
                      title: 'توزيع لباس صيفي',
                      context: context,
                      fields1: [
                        {'label': 'عدد الكوبونات المتاح:',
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
                        {'label': 'عدد المستفيدين الكلي:',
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
                  else if (value == 'لباس شتوي') {

                    showCustomDialog(
                        title: 'توزيع لباس شتوي',
                        context: context,
                        fields1: [
                          {'label': 'عدد الكوبونات المتاح:',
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
                          {'label': 'عدد المستفيدين الكلي:',
                            'value': '20000'},

                        ],
                        onPressed: (){}
                    );

                  }
                  else if (value == 'حذاء صيفي') {
                    showCustomDialog(
                        title: 'توزيع حذاء صيفي',
                        context: context,
                        fields1: [
                          {'label': 'عدد الكوبونات المتاح:',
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
                          {'label': 'عدد المستفيدين الكلي:',
                            'value': '20000'},

                        ],
                        onPressed: (){}
                    );
                       }
                  else if (value == 'حذاء شتوي') {
                    showCustomDialog(
                        title: 'توزيع حذاء شتوي',
                        context: context,
                        fields1: [
                          {'label': 'عدد الكوبونات المتاح:',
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
                          {'label': 'عدد المستفيدين الكلي:',
                            'value': '20000'},

                        ],
                        onPressed: (){}
                    );
                  }
                  else if (value == 'قرطاسية') {


                    showCustomDialog(
                        title: 'توزيع قرطاسية',
                        context: context,
                        fields1: [
                          {'label': 'عدد الحقائب المتاحة:',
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
                          {'label': 'عدد المستفيدين الكلي:',
                            'value': '20000'},

                        ],
                        onPressed: (){}
                    );
                  }
                  else if (value == 'أخرى') {

                  };
                },
                icon: Icon(
                  Icons.add,
                  size: 30,
                  color:ConstColors.darkBlue,
                ),
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                    value: 'لباس صيفي',
                    child: Text('لباس صيفي'),
                  ),
                  PopupMenuItem(
                    value: 'لباس شتوي',
                    child: Text('لباس شتوي'),
                  ),
                  PopupMenuItem(
                    value: 'حذاء صيفي',
                    child: Text('حذاء صيفي'),
                  ),
                  PopupMenuItem(
                    value: 'حذاء شتوي',
                    child: Text('حذاء شتوي'),
                  ),
                  PopupMenuItem(
                    value: 'قرطاسية',
                    child: Text('قرطاسية'),
                  ),
                  PopupMenuItem(
                    value: 'أخرى',
                    child: Text('أخرى'),
                  ),
                ],
              )

            ],
          ),


          SizedBox(height: 20),

          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1, // نسبة العرض إلى الارتفاع
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    buildCustomCard(

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          labeledText("اسم المعيل", "محمد أحمد"),
                          labeledText("عدد الأطفال", "3"),
                          labeledText("التصنيف", "أولوية"),
                          labeledText("الرصيد الإجمالي", "500 ل.س"),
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
                        onPressed: () {},
                        child: Text("تفاصيل",
                          // style: TextStyle(color:ConstColors.orange),
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),

        ],
      ),
    );


  }





}
