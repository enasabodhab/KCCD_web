
import 'package:flutter/material.dart';

import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';

class SponsorshipAdminStationeryInKindDonationsScreen extends StatelessWidget {
  final List<Map<String, String>> elements =  List.generate(
    50,
        (index) => {
      "type": "حقيبة كبيرة",
      "number": "9",
      "actualPriceOfPiece": "87",
      "finalPrice": "87",
    },
  );
  final List<Map<String, String>> bags =  List.generate(
    50,
        (index) => {
      "class":"الاول",
      "NumberOfBags": "50",
      "price": "5000 ل.س",

    },
  );
  final List<Map<String, String>> bills =  List.generate(
    50,
        (index) => {


      "StoreName": "محل رقم ${index+1}",

      "NumberOfCoupons": "22",
      "valueOfCoupon": "500",
      "actualfinalvalue": "78",
      "amountpaid": "78",
      "Savings": "700",
    },
  );

  SponsorshipAdminStationeryInKindDonationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text(ConstStrings.TheStationery),
            automaticallyImplyLeading: false,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    ConstStrings.TotalNumberOfBags+": 300",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: TabBar(
                  labelColor: ConstColors.darkBlue,

                  indicatorColor: ConstColors.darkBlue,

                  dividerColor: Colors.white,
                  tabs: const [
                    Tab(text:ConstStrings.TheElements),
                    Tab(text:ConstStrings.bags),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    buildElementsTab(context),
                    buildBagsTab(context),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildElementsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                // _buildTableHeader(),
                buildCustomTableHeader(
                  [
                    CustomTableCell(text: ConstStrings.type ,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.TheNumber,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.actualPriceOfPiece,
                      textColor: ConstColors.darkBlue,

                     ),
                    CustomTableCell(text: ConstStrings.finalPrice,
                      textColor: ConstColors.darkBlue,),

                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 802,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: elements.length,
                    itemBuilder: (context, index) {
                      final element = elements[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: element['type'] ?? ""),

                          CustomTableCell(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [

                                    Column(
                                      children: [
                                        Tooltip(
                                          message: 'زيادة عدد عناصر النوع',

                                          child: GestureDetector(
                                            onTap: () {
                                              // ✅ زيادة العدد
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.green.shade100,
                                              ),
                                              padding: const EdgeInsets.all(4),
                                              child: const Icon(Icons.add, size: 16, color: Colors.green),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Tooltip(
                                          message: 'نقصان عدد عناصر النوع',

                                          child: GestureDetector(
                                            onTap: () {
                                              // ✅ تنقيص العدد
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.red.shade100,
                                              ),
                                              padding: const EdgeInsets.all(4),
                                              child: const Icon(Icons.remove, size: 16, color: Colors.red),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      element['number'] ?? "",
                                      style: const TextStyle(fontSize: 14, color: Colors.black),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),

                          CustomTableCell(text: element['actualPriceOfPiece'] ?? "",),
                          CustomTableCell(text: element['finalPrice'] ?? ""),

                        ],
                      )
                      ;

                    },
                  ),
                ),

              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            textColor:  Colors.white,
            iconColor:  Colors.white,
            color: ConstColors.orange,
            onPressed: (){
              final _formKey = GlobalKey<FormState>();
              final type = TextEditingController();
              final number = TextEditingController();
              final price = TextEditingController();




              showCustomDialog(
                context: context,
                title: ConstStrings.AddNewItem,
                contentBuilder: (setStateDialog) {
                  return [
                    SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            Text(
                              "يرجى إدخال معلومات العنصر:",
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 40),

                            buildTextFormField(
                              prefixIcon: Icons.border_color_outlined,
                              controller: type,
                              label:'نوع العنصر',
                              keyboardType: TextInputType.text,

                            ),
                            const SizedBox(height: 20),
                            buildTextFormField(
                              prefixIcon: Icons.numbers,
                              controller: number,
                              label:'العدد',
                              keyboardType: TextInputType.text,

                            ),
                            const SizedBox(height: 20), buildTextFormField(
                              prefixIcon: Icons.attach_money,
                              controller: price,
                              label:ConstStrings.Price,
                              keyboardType: TextInputType.text,

                            ),




                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ];
                },

                primaryButtonText: "حفظ",
                primaryButtonIcon: Icons.save,
                primaryButtonAction: () {
                  if (_formKey.currentState!.validate()) {

                  }
                },

                secondaryButtonText: "تجاهل",
                secondaryButtonIcon: Icons.cancel,
                secondaryButtonAction: () {
                  Navigator.of(context).pop(); // إغلاق النافذة فقط
                },
              );

            },
            text:ConstStrings.AddNewItem ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }
  Widget buildBagsTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [

        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                buildCustomTableHeader(
                  [
                    CustomTableCell(text: ConstStrings.TheClass ,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text:ConstStrings.NumberBfBags,
                      textColor: ConstColors.darkBlue,),
                    CustomTableCell(text: ConstStrings.Price,
                      textColor: ConstColors.darkBlue,),
                  ],
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 602,
                  height: screenHeight *0.7,
                  child: ListView.builder(
                    itemCount: bags.length,
                    itemBuilder: (context, index) {
                      final bag  = bags[index];

                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: bag ['class'] ?? ""),
                          CustomTableCell(text: bag ['NumberOfBags'] ?? ""),
                          CustomTableCell(text: bag ['price'] ?? ""),

                        ],
                      )
                      ;

                    },
                  ),
                ),

              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: customButton(
            textColor:  Colors.white,
            iconColor:  Colors.white,
            color: ConstColors.orange,
            onPressed: (){
              final _formKey = GlobalKey<FormState>();
              // final type = TextEditingController();
              String? selectedClass;
              List<Map<String, dynamic>> items = [
                {'label': 'حقيبة كبيرة', 'count': 2},
                {'label': 'حقيبة صغيرة', 'count': 2},
                {'label': 'دفتر انجليزي', 'count': 2},
                {'label': 'دفتر عربي', 'count': 2},
                {'label': 'أقلام حبر', 'count': 2},
                {'label': 'قلم رصاص', 'count': 2},
                {'label': 'ممحاة', 'count': 2},
                {'label': 'مبراة', 'count': 2},


              ];

              showCustomDialog(
                context: context,
                title: 'تعبئة حقيبة',
                // primaryButtonText: 'تعبئة',
                // primaryButtonIcon: Icons.check,
                // primaryButtonAction: () {
                //   // قم بالحفظ أو الإجراء المطلوب
                //   Navigator.of(context).pop();
                // },
                contentBuilder: (setStateDialog) {
                  // return buildBagFillingDialogContent(setStateDialog);
                  return [
                    Form(
                      key: _formKey,
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          "يرجى اختيار الصف الدراسي وتحديد كمية العناصر المراد اضافتها للحقيبة .",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 30),

                        buildDropdownField(
                          label:ConstStrings.classroom ,
                          items: ['الصف الأول', 'الصف الثاني', 'الصف الثالث','الصف الرابع','الصف الخامس','الصف السادس','الصف السابع','الصف الثامن','الصف التاسع','الصف العاشر','الصف الحادي عشر','البكالوريا'],
                          prefixIcon: Icons.school,

                          selectedValue: selectedClass,
                          onChanged: (value) {
                            selectedClass = value;
                          },
                        ),

                        const SizedBox(height: 24),


                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            runSpacing: 20,
                            spacing: 20,
                            children: items.map((item) {
                              return Container(
                                width: 110,
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: ConstColors.darkBlue, width: 1.2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.teal.shade50,
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      item['label'],
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: ConstColors.darkBlue,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: ConstColors.darkBlue),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.add_circle_outline),
                                              color: Colors.teal,
                                              onPressed: () {
                                                setStateDialog(() {
                                                  item['count'] += 1;
                                                });
                                              },
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 4),
                                              child: Text(
                                                '${item['count']}',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.remove_circle_outline),
                                              color: Colors.teal,
                                              onPressed: () {
                                                setStateDialog(() {
                                                  if (item['count'] > 0) item['count'] -= 1;
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),

                      ],
                    )),


                  ];


                },
                primaryButtonText: "حفظ",
                primaryButtonIcon: Icons.save,
                primaryButtonAction: () {
                  if (_formKey.currentState!.validate()) {

                  }
                },

                secondaryButtonText: "تجاهل",
                secondaryButtonIcon: Icons.cancel,
                secondaryButtonAction: () {
                  Navigator.of(context).pop(); // إغلاق النافذة فقط
                },
              );

            },
            text:ConstStrings.PackingBag ,
            icon: Icons.add,
          ),

        ),
      ],
    );
  }
  // List<String> grades = ['الصف الأول', 'الصف الثاني', 'الصف الثالث'];
  // String? selectedGrade;
  //
  // List<Map<String, dynamic>> items = [
  //   {'label': 'حقيبة كبيرة', 'count': 2},
  //   {'label': 'حقيبة صغيرة', 'count': 2},
  //   {'label': 'دفتر انجليزي', 'count': 2},
  //   {'label': 'دفتر عربي', 'count': 2},
  //   {'label': 'أقلام حبر', 'count': 2},
  //   {'label': 'قلم رصاص', 'count': 2},
  //   {'label': 'ممحاة', 'count': 2},
  //   {'label': 'مبراة', 'count': 2},
  //
  // ];
  //
  // List<Widget> buildBagFillingDialogContent(void Function(void Function()) setStateDialog) {
  //   return [
  //     // ✅ Dropdown لاختيار الصف
  //     Row(
  //       children: [
  //         const SizedBox(width: 12),
  //         const Text('الصف الدراسي:', style: TextStyle(fontSize: 14)),
  //         const SizedBox(width: 12),
  //         Expanded(
  //           child: Container(
  //             decoration: BoxDecoration(
  //               border: Border.all(color: Colors.teal),
  //               borderRadius: BorderRadius.circular(8),
  //             ),
  //             padding: const EdgeInsets.symmetric(horizontal: 12),
  //             child: DropdownButton<String>(
  //               value: selectedGrade,
  //               isExpanded: true,
  //               underline: const SizedBox(),
  //               hint: const Text('اختر'),
  //               icon: const Icon(Icons.keyboard_arrow_down),
  //               items: grades.map((grade) {
  //                 return DropdownMenuItem<String>(
  //                   value: grade,
  //                   child: Text(grade),
  //                 );
  //               }).toList(),
  //               onChanged: (value) {
  //                 setStateDialog(() {
  //                   selectedGrade = value;
  //                 });
  //               },
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //     const SizedBox(height: 24),
  //
  //
  //     Wrap(
  //       alignment: WrapAlignment.center,
  //       runSpacing: 20,
  //       spacing: 20,
  //       children: items.map((item) {
  //         return Container(
  //           width: 110,
  //           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(12),
  //             border: Border.all(color: Colors.teal.shade200, width: 1.2),
  //             boxShadow: [
  //               BoxShadow(
  //                 color: Colors.teal.shade50,
  //                 blurRadius: 6,
  //                 offset: const Offset(0, 3),
  //               ),
  //             ],
  //           ),
  //           child: Column(
  //             children: [
  //               Text(
  //                 item['label'],
  //                 style: const TextStyle(
  //                   fontSize: 13,
  //                   fontWeight: FontWeight.bold,
  //                   color: ConstColors.darkBlue,
  //                 ),
  //                 textAlign: TextAlign.center,
  //               ),
  //               const SizedBox(height: 10),
  //               Container(
  //                 decoration: BoxDecoration(
  //                   border: Border.all(color: Colors.teal),
  //                   borderRadius: BorderRadius.circular(8),
  //                 ),
  //                 child: FittedBox(
  //                   fit: BoxFit.scaleDown,
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       IconButton(
  //                         icon: const Icon(Icons.add_circle_outline),
  //                         color: Colors.teal,
  //                         onPressed: () {
  //                           setStateDialog(() {
  //                             item['count'] += 1;
  //                           });
  //                         },
  //                       ),
  //                       Padding(
  //                         padding: const EdgeInsets.symmetric(horizontal: 4),
  //                         child: Text(
  //                           '${item['count']}',
  //                           style: const TextStyle(
  //                             fontSize: 15,
  //                             fontWeight: FontWeight.bold,
  //                             color: Colors.black,
  //                           ),
  //                         ),
  //                       ),
  //                       IconButton(
  //                         icon: const Icon(Icons.remove_circle_outline),
  //                         color: Colors.teal,
  //                         onPressed: () {
  //                           setStateDialog(() {
  //                             if (item['count'] > 0) item['count'] -= 1;
  //                           });
  //                         },
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       }).toList(),
  //     ),
  //
  //   ];
  // }


}
