// import 'package:flutter/material.dart';
// import 'package:responsive_framework/responsive_framework.dart';
//
// class FamilyDetailsScreen extends StatelessWidget {
//   const FamilyDetailsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//            children: [
//              Column(
//                children: [
//                  // ✅ الرصيد
//                  Align(
//                    alignment: Alignment.topRight,
//                    child: Text(
//                      "الرصيد : 100,000,000 ل.س",
//                      style: TextStyle(
//                        fontWeight: FontWeight.bold,
//                        fontSize: 18,
//                        color: Colors.teal,
//                      ),
//                    ),
//                  ),
//
//                  SizedBox(height: 20),
//
//                  // ✅ معلومات العائلة والسكن
//                  ResponsiveRowColumn(
//                    layout: MediaQuery.of(context).size.width < 800
//                        ? ResponsiveRowColumnType.COLUMN
//                        : ResponsiveRowColumnType.ROW,
//
//                    rowSpacing: 16,
//                    columnSpacing: 16,
//                    children: [
//                      ResponsiveRowColumnItem(
//                        rowFlex: 1,
//                        child: _buildCard("معلومات العائلة", [
//                          _infoRow(Icons.person, "اسم الأم:", "فاطمة"),
//                          _infoRow(Icons.person, "اسم الأب:", "محمد"),
//                          _infoRow(Icons.person, "المعيل:", "محمد"),
//                          _infoRow(Icons.people, "الحالة الاجتماعية:", "مطلقة"),
//                          _infoRow(Icons.favorite, "الحالة الصحية:", "محمد"),
//                          _infoRow(Icons.group, "صلة القرابة:", "عم"),
//                        ]),
//                      ),
//                      ResponsiveRowColumnItem(
//                        rowFlex: 1,
//                        child: _buildCard("معلومات السكن والتواصل", [
//                          _infoRow(Icons.location_on, "مكان السكن:", "الكسوة - الشارع العام"),
//                          _infoRow(Icons.home, "حالة السكن:", "جيدة"),
//                          _infoRow(Icons.house, "طبيعة السكن:", "جيدة"),
//                          _infoRow(Icons.call, "رقم التواصل:", "098898989"),
//                          _infoRow(Icons.person, "الوصي:", "محمد"),
//                        ]),
//                      ),
//                    ],
//                  ),
//
//                  SizedBox(height: 20),
//
//                  // ✅ الأطفال
//                  Align(
//                    alignment: Alignment.topRight,
//                    child: Text(
//                      "الأطفال",
//                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//                    ),
//                  ),
//                  SizedBox(height: 10),
//
//                  SingleChildScrollView(
//                    child: ResponsiveRowColumn(
//                      layout: MediaQuery.of(context).size.width < 800
//                          ? ResponsiveRowColumnType.COLUMN
//                          : ResponsiveRowColumnType.ROW,
//
//                      rowSpacing: 16,
//                      columnSpacing: 16,
//                      children: [
//                        ResponsiveRowColumnItem(
//                          rowFlex: 1,
//                          child: _buildCard("",
//                              [
//                                _infoRow(Icons.person, "اسم الطفل:", "خالد"),
//                                _infoRow(Icons.badge, "العمر:", "12"),
//                                _infoRow(Icons.school, "الصف الدراسي:", "الرابع"),
//                                _infoRow(Icons.menu_book, "قرطاسية:", "100.000 ل.س"),
//                                _infoRow(Icons.checkroom, "لباس وحذاء:", "100.000 ل.س"),
//                                _infoRow(Icons.card_giftcard, "توزيعات أخرى:", "100.000 ل.س"),
//                                _infoRow(Icons.cast_for_education, "دورات تدريبية:", "100.000 ل.س"),
//                                _infoRow(Icons.type_specimen, "نوع الكفالة:", "خارجية"),
//                              ]
//                          ),
//                        ),
//                        ResponsiveRowColumnItem(
//                          rowFlex: 1,
//                          child: _buildCard("",
//                              [
//                                _infoRow(Icons.person, "اسم الطفل:", "سارة"),
//                                _infoRow(Icons.badge, "العمر:", "10"),
//                                _infoRow(Icons.school, "الصف الدراسي:", "الثالث"),
//                                _infoRow(Icons.menu_book, "قرطاسية:", "100.000 ل.س"),
//                                _infoRow(Icons.checkroom, "لباس وحذاء:", "100.000 ل.س"),
//                                _infoRow(Icons.card_giftcard, "توزيعات أخرى:", "100.000 ل.س"),
//                                _infoRow(Icons.cast_for_education, "دورات تدريبية:", "100.000 ل.س"),
//                                _infoRow(Icons.type_specimen, "نوع الكفالة:", "داخلية"),
//                              ]
//                          ),
//                        ),
//                      ],
//                    ),
//                  ),
//
//                  SizedBox(height: 20),
//
//                  // ✅ زر تعديل
//                  Align(
//                    alignment: Alignment.bottomLeft,
//                    child: ElevatedButton.icon(
//                      style: ElevatedButton.styleFrom(
//                        backgroundColor: Colors.amber.shade700,
//                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                      ),
//                      onPressed: () {},
//                      icon: Icon(Icons.edit, color: Colors.white),
//                      label: Text("تعديل", style: TextStyle(color: Colors.white)),
//                    ),
//                  ),
//                ],
//              ),
//            ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCard(String title, List<Widget> children) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (title.isNotEmpty)
//               Center(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18,
//                     color: Colors.teal,
//                   ),
//                 ),
//               ),
//             SizedBox(height: 10),
//             ...children,
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _infoRow(IconData icon, String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8.0),
//       child: Row(
//         children: [
//           Icon(icon, size: 20, color: Colors.teal),
//           SizedBox(width: 8),
//           Expanded(
//             child: RichText(
//               text: TextSpan(
//                 text: "$label ",
//                 style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//                 children: [
//                   TextSpan(
//                     text: value,
//                     style: TextStyle(fontWeight: FontWeight.normal),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class FamilyDetailsScreen extends StatelessWidget {
  const FamilyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        appBar: AppBar(
          // title: ,
         leading: Text("الرصيد : 100,000,000 ل.س"),
        ),
        backgroundColor: Colors.grey.shade100,
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
              child: ListView(
                children: [
                  // ✅ معلومات العائلة والسكن
                  ResponsiveRowColumn(
                    layout: MediaQuery.of(context).size.width < 800
                        ? ResponsiveRowColumnType.COLUMN
                        : ResponsiveRowColumnType.ROW,
                    rowSpacing: 16,
                    columnSpacing: 16,
                    children: [
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: _buildCard("معلومات العائلة", [
                          _infoRowDouble(Icons.person, "اسم الأم:", "فاطمة", Icons.favorite, "الحالة الصحية:", "محمد"),
                          _infoRowDouble(Icons.person, "اسم الأب:", "محمد", Icons.group, "صلة القرابة:", "عم"),
                          _infoRowDouble(Icons.person, "المعيل:", "محمد", Icons.people, "الحالة الاجتماعية:", "مطلقة"),
                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: _buildCard("معلومات السكن والتواصل", [
                          _infoRowDouble(Icons.location_on, "مكان السكن:", "الكسوة - الشارع العام", Icons.call, "رقم التواصل:", "098898989"),
                          _infoRowDouble(Icons.home, "حالة السكن:", "جيدة", Icons.house, "طبيعة السكن:", "جيدة"),
                          _infoRow(Icons.person, "الوصي:", "محمد"),
                        ]),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  // ✅ الأطفال
                  Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      "الأطفال",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 10),

                  ResponsiveRowColumn(
                    layout: MediaQuery.of(context).size.width < 800
                        ? ResponsiveRowColumnType.COLUMN
                        : ResponsiveRowColumnType.ROW,
                    rowSpacing: 16,
                    columnSpacing: 16,
                    children: [
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: _buildCard("", [
                          _infoRowDouble(Icons.person, "اسم الطفل:", "خالد", Icons.badge, "العمر:", "12"),
                          _infoRowDouble(Icons.school, "الصف الدراسي:", "الرابع", Icons.menu_book, "قرطاسية:", "100.000 ل.س"),
                          _infoRowDouble(Icons.checkroom, "لباس وحذاء:", "100.000 ل.س", Icons.card_giftcard, "توزيعات أخرى:", "100.000 ل.س"),
                          _infoRowDouble(Icons.cast_for_education, "دورات تدريبية:", "100.000 ل.س", Icons.type_specimen, "نوع الكفالة:", "خارجية"),
                        ]),
                      ),
                      ResponsiveRowColumnItem(
                        rowFlex: 1,
                        child: _buildCard("", [
                          _infoRowDouble(Icons.person, "اسم الطفل:", "سارة", Icons.badge, "العمر:", "10"),
                          _infoRowDouble(Icons.school, "الصف الدراسي:", "الثالث", Icons.menu_book, "قرطاسية:", "100.000 ل.س"),
                          _infoRowDouble(Icons.checkroom, "لباس وحذاء:", "100.000 ل.س", Icons.card_giftcard, "توزيعات أخرى:", "100.000 ل.س"),
                          _infoRowDouble(Icons.cast_for_education, "دورات تدريبية:", "100.000 ل.س", Icons.type_specimen, "نوع الكفالة:", "داخلية"),
                        ]),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ✅ زر تعديل ثابت
            Positioned(
              bottom: 20,
              left: 20,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade700,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {},
                icon: Icon(Icons.edit, color: Colors.white),
                label: Text("تعديل", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title.isNotEmpty)
              Center(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.teal,
                  ),
                ),
              ),
            if (title.isNotEmpty) SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.teal),
          SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: "$label ",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: value,
                    style: TextStyle(fontWeight: FontWeight.normal),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRowDouble(
      IconData icon1, String label1, String value1,
      IconData icon2, String label2, String value2) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Icon(icon1, size: 20, color: Colors.teal),
                  SizedBox(width: 4),
                  Text("$label1 ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("$value1"),
                ],
              ),

          ],),
       Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon2, size: 20, color: Colors.teal),
                  SizedBox(width: 4),
                  Text("$label2 ", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("$value2"),
                ],
              ),

            ],
          ),


        ],
      ),
    );
  }
}
