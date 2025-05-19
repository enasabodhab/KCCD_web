// import 'package:flutter/material.dart';
//
// class StoreCouponsScreen extends StatelessWidget {
//   final List<Map<String, String>> stores = [
//     {
//       "name": "موفا",
//       "type": "لباس",
//       "gender": "ذكر/أنثى",
//       "age": "12 ,20",
//       "address": "الشارع العام"
//     },
//     {
//       "name": "خطواتي",
//       "type": "أحذية",
//       "gender": "ذكر/أنثى",
//       "age": "كل الأعمار",
//       "address": "القطاع الأول"
//     },
//   ];
//
//   StoreCouponsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           // backgroundColor: Colors.teal.shade700,
//           title: const Text("اللباس والأحذية"),
//           actions: const [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Center(
//                 child: Text(
//                   "عدد الكوبونات الكلي: 300",
//                   style: TextStyle(fontSize: 16, color: Colors.white),
//                 ),
//               ),
//
//             )
//           ],
//           automaticallyImplyLeading: false,
//
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _buildTableHeader(),
//               const SizedBox(height: 4),
//               ...stores.map(_buildTableRow).toList(),
//               const Spacer(),
//               Align(
//                 alignment: Alignment.bottomLeft,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.amber.shade700,
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   ),
//                   onPressed: () {},
//                   child: const Text("إضافة محل"),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTableHeader() {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.teal.shade100),
//       ),
//       child: Row(
//         children: const [
//           _TableCell(text: "", flex: 1), // للحذف
//           _TableCell(text: "اسم المحل"),
//           _TableCell(text: "نوع المحل"),
//           _TableCell(text: "الجنس"),
//           _TableCell(text: "العمر"),
//           _TableCell(text: "العنوان"),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTableRow(Map<String, String> store) {
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.teal.shade100),
//       ),
//       child: Row(
//         children: [
//           const _TableCell(
//             child: Icon(Icons.delete, color: Colors.red),
//             flex: 1,
//           ),
//           _TableCell(text: store["name"] ?? ""),
//           _TableCell(text: store["type"] ?? ""),
//           _TableCell(text: store["gender"] ?? ""),
//           _TableCell(text: store["age"] ?? ""),
//           _TableCell(text: store["address"] ?? ""),
//         ],
//       ),
//     );
//   }
// }
//
// class _TableCell extends StatelessWidget {
//   final String? text;
//   final Widget? child;
//   final int flex;
//
//   const _TableCell({
//     this.text,
//     this.child,
//     this.flex = 2,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: flex,
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         alignment: Alignment.center,
//         child: child ??
//             Text(
//               text ?? "",
//               style: const TextStyle(fontSize: 14),
//             ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../../constant/colors.dart';

class StoreCouponsScreen extends StatelessWidget {
  final List<Map<String, String>> stores = [
    {
      "name": "موضا",
      "type": "لباس",
      "gender": "ذكر/أنثى",
      "age": "12 ,20",
      "address": "الشارع العام"
    },
    {
      "name": "خطواتي",
      "type": "أحذية",
      "gender": "ذكر/أنثى",
      "age": "كل الأعمار",
      "address": "القطاع الأول"
    },
  ];

  StoreCouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("اللباس والأحذية"),
            automaticallyImplyLeading: false,
            actions: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    "عدد الكوبونات الكلي: 300",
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
                width: 400,
                child: TabBar(
                  labelColor: ConstColors.darkBlue,

                  indicatorColor: ConstColors.darkBlue,

                  dividerColor: Colors.white,
                  tabs: const [
                    Tab(text: "المحلات الشريكة"),
                    Tab(text: "الكوبونات"),
                    Tab(text: "الفواتير"),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildStoreTab(context),
                    const Center(child: Text("صفحة الكوبونات")),
                    const Center(child: Text("صفحة الفواتير")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStoreTab(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children: [
                _buildTableHeader(),
                const SizedBox(height: 4),
                ...stores.map(_buildTableRow).toList(),
                const SizedBox(height: 100), // لتجنب تغطية زر الإضافة
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 16,
          left: 16,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber.shade700,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: () {},
            child: const Text("إضافة محل"),
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal.shade100),
      ),
      child: Row(
        children: const [
          _TableCell(text: "اسم المحل"),
          _TableCell(text: "نوع المحل"),
          _TableCell(text: "الجنس"),
          _TableCell(text: "العمر"),
          _TableCell(text: "العنوان"),
          _TableCell(text: "", isIcon: true), // للحذف
        ],
      ),
    );
  }

  Widget _buildTableRow(Map<String, String> store) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal.shade100),
      ),
      child: Row(
        children: [
          _TableCell(text: store["name"] ?? ""),
          _TableCell(text: store["type"] ?? ""),
          _TableCell(text: store["gender"] ?? ""),
          _TableCell(text: store["age"] ?? ""),
          _TableCell(text: store["address"] ?? ""),
           _TableCell(
            child: IconButton(

             icon:  Icon(Icons.delete, color: Colors.red),
              onPressed: (){},
            ),
            isIcon: true,
          ),
        ],
      ),
    );
  }
}

class _TableCell extends StatelessWidget {
  final String? text;
  final Widget? child;
  final bool isIcon;

  const _TableCell({
    this.text,
    this.child,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isIcon ? 60 : 150,
      padding: const EdgeInsets.all(12),
      alignment: Alignment.center,
      child: child ??
          Text(
            text ?? "",
            style: const TextStyle(fontSize: 14),
          ),
    );
  }
}
