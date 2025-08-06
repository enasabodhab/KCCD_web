// import 'package:flutter/material.dart';
// import '../../component/dialog_component.dart';
// import '../../component/tableComponents.dart';
// import '../../constant/colors.dart';
// import 'SectionBooksScreen.dart';
//
// class LibrarySectionsScreen extends StatefulWidget {
//   const LibrarySectionsScreen({super.key});
//
//   @override
//   State<LibrarySectionsScreen> createState() => _LibrarySectionsScreenState();
// }
//
// class _LibrarySectionsScreenState extends State<LibrarySectionsScreen> {
//   final List<Map<String, dynamic>> sections = [
//     {
//       'title': 'الكتب العلمية',
//       'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
//       'booksCount': 120,
//     },
//     {
//       'title': 'الكتب الأدبية',
//       'description': 'روايات وقصص من الأدب العربي والعالمي.',
//       'booksCount': 95,
//     },
//     {
//       'title': 'كتب البرمجة والتقنية',
//       'description': 'لغات برمجة مثل Python، Java وFlutter.',
//       'booksCount': 60,
//     },
//     {
//       'title': 'كتب الأطفال',
//       'description': 'قصص مصورة وتعليمية للأطفال.',
//       'booksCount': 80,
//     },
//   ];
//
//   List<Map<String, dynamic>> filteredSections = [];
//
//   final TextEditingController titleController = TextEditingController();
//   final TextEditingController descController = TextEditingController();
//   final TextEditingController searchController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     filteredSections = List.from(sections);
//   }
//
//   void _filterSections(String query) {
//     setState(() {
//       filteredSections = sections.where((section) {
//         return section['title'].toString().contains(query) ||
//             section['description'].toString().contains(query);
//       }).toList();
//     });
//   }
//
//   void _showAddSectionDialog() {
//     titleController.clear();
//     descController.clear();
//
//     showCustomDialog(
//       context: context,
//       title: 'إضافة قسم جديد',
//       customWidth: 400,
//       customHeight: 300,
//       contentBuilder: (_) => [
//         TextFormField(
//           controller: titleController,
//           decoration: const InputDecoration(
//             labelText: 'اسم القسم',
//             border: OutlineInputBorder(),
//           ),
//         ),
//         const SizedBox(height: 16),
//         TextFormField(
//           controller: descController,
//           decoration: const InputDecoration(
//             labelText: 'وصف القسم',
//             border: OutlineInputBorder(),
//           ),
//         ),
//       ],
//       primaryButtonText: 'إضافة',
//       primaryButtonIcon: Icons.add,
//       primaryButtonAction: () {
//         setState(() {
//           sections.add({
//             'title': titleController.text,
//             'description': descController.text,
//             'booksCount': 0,
//           });
//           _filterSections(searchController.text);
//         });
//         Navigator.of(context).pop();
//       },
//       secondaryButtonText: 'إلغاء',
//       secondaryButtonIcon: Icons.close,
//       secondaryButtonAction: () => Navigator.pop(context),
//     );
//   }
//
//   void _deleteSection(int index) {
//     showCustomDialog(
//       context: context,
//       title: "تأكيد الحذف",
//       customHeight: 250,
//       customWidth: 300,
//       contentBuilder: (_) => [
//         const Text("هل أنت متأكد من حذف هذا القسم؟"),
//       ],
//       primaryButtonText: "حذف",
//       primaryButtonIcon: Icons.delete,
//       primaryButtonAction: () {
//         setState(() {
//           sections.removeAt(index);
//           _filterSections(searchController.text);
//         });
//         Navigator.of(context).pop();
//       },
//       secondaryButtonText: "إلغاء",
//       secondaryButtonIcon: Icons.cancel,
//       secondaryButtonAction: () {
//         Navigator.of(context).pop();
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("أقسام المكتبة", style: TextStyle(fontWeight: FontWeight.bold)),
//           backgroundColor: ConstColors.darkBlue,
//           actions: [
//             IconButton(
//               onPressed: _showAddSectionDialog,
//               icon: const Icon(Icons.add),
//               tooltip: 'إضافة قسم جديد',
//             )
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Align(
//             alignment: Alignment.centerLeft,
//             child: SizedBox(
//               width: 750, // العرض الثابت لكل من مربع البحث والجدول
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // مربع البحث
//                   TextField(
//                     controller: searchController,
//                     onChanged: _filterSections,
//                     decoration: InputDecoration(
//                       prefixIcon: const Icon(Icons.search),
//                       hintText: 'ابحث عن قسم...',
//                       filled: true,
//                       fillColor: Colors.grey[100],
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         borderSide: BorderSide.none,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   buildCustomTableHeader([
//                     CustomTableCell(text: "اسم التصنيف", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "وصف التصنيف", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "عدد الكتب", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "", isIcon: true),
//                     CustomTableCell(text: "", isIcon: true),
//                   ]),
//                   const SizedBox(height: 8),
//                   ...filteredSections.asMap().entries.map((entry) {
//                     final index = entry.key;
//                     final section = entry.value;
//                     return buildCustomTableRow(
//                       cells: [
//                         CustomTableCell(text: section['title']),
//                         CustomTableCell(text: section['description']),
//                         CustomTableCell(text: section['booksCount'].toString()),
//                         CustomTableCell(
//                           isIcon: true,
//                           child: SizedBox(
//                             width: 60,
//                             child: IconButton(
//                               icon: const Icon(Icons.visibility, color: ConstColors.orange),
//                               tooltip: "عرض التفاصيل",
//                               onPressed: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (_) => SectionBooksScreen(sectionTitle: section['title']),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                         CustomTableCell(
//                           isIcon: true,
//                           child: Tooltip(
//                             message: "حذف القسم",
//                             child: IconButton(
//                               icon: const Icon(Icons.delete, color: Colors.red),
//                               onPressed: () => _deleteSection(index),
//                             ),
//                           ),
//                         ),
//                       ],
//                     );
//                   }).toList(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'SectionBooksScreen.dart';

class LibrarySectionsScreen extends StatefulWidget {
  const LibrarySectionsScreen({super.key});

  @override
  State<LibrarySectionsScreen> createState() => _LibrarySectionsScreenState();
}

class _LibrarySectionsScreenState extends State<LibrarySectionsScreen> {
  // ... (بقية المتغيرات والدوال تبقى كما هي)
  final List<Map<String, dynamic>> sections = [
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
    },
    {
      'title': 'الكتب الأدبية',
      'description': 'روايات وقصص من الأدب العربي والعالمي.',
      'booksCount': 95,
    },
    {
      'title': 'كتب البرمجة والتقنية',
      'description': 'لغات برمجة مثل Python، Java وFlutter.',
      'booksCount': 60,
    },
    {
      'title': 'كتب الأطفال',
      'description': 'قصص مصورة وتعليمية للأطفال.',
      'booksCount': 80,
    },
  ];

  List<Map<String, dynamic>> filteredSections = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredSections = List.from(sections);
  }

  void _filterSections(String query) {
    setState(() {
      filteredSections = sections.where((section) {
        return section['title'].toString().contains(query) ||
            section['description'].toString().contains(query);
      }).toList();
    });
  }

  void _showAddSectionDialog() {
    titleController.clear();
    descController.clear();

    showCustomDialog(
      context: context,
      title: 'إضافة قسم جديد',
      customWidth: 400,
      customHeight: 300,
      contentBuilder: (_) => [
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(
            labelText: 'اسم القسم',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: descController,
          decoration: const InputDecoration(
            labelText: 'وصف القسم',
            border: OutlineInputBorder(),
          ),
        ),
      ],
      primaryButtonText: 'إضافة',
      primaryButtonIcon: Icons.add,
      primaryButtonAction: () {
        setState(() {
          sections.add({
            'title': titleController.text,
            'description': descController.text,
            'booksCount': 0,
          });
          _filterSections(searchController.text);
        });
        Navigator.of(context).pop();
      },
      secondaryButtonText: 'إلغاء',
      secondaryButtonIcon: Icons.close,
      secondaryButtonAction: () => Navigator.pop(context),
    );
  }

  void _deleteSection(int index) {
    showCustomDialog(
      context: context,
      title: "تأكيد الحذف",
      customHeight: 250,
      customWidth: 300,
      contentBuilder: (_) => [
        const Text("هل أنت متأكد من حذف هذا القسم؟"),
      ],
      primaryButtonText: "حذف",
      primaryButtonIcon: Icons.delete,
      primaryButtonAction: () {
        setState(() {
          sections.removeAt(index);
          _filterSections(searchController.text);
        });
        Navigator.of(context).pop();
      },
      secondaryButtonText: "إلغاء",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () {
        Navigator.of(context).pop();
      },
    );
  }
 @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("أقسام المكتبة", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: ConstColors.darkBlue,
          actions: [
            IconButton(
              onPressed: _showAddSectionDialog,
              icon: const Icon(Icons.add),
              tooltip: 'إضافة قسم جديد',
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topRight, // تغيير إلى topRight
            child: SizedBox(
              width: 750,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end, // تغيير إلى end
                children: [
                  SizedBox(
                    width: 750,
                    child: TextField(
                      controller: searchController,
                      onChanged: _filterSections,
                      textAlign: TextAlign.right, // محاذاة النص لليمين
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: 'ابحث عن قسم...',
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Container(
                      width: 750,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Column(
                        children: [
                          // رأس الجدول
                          buildCustomTableHeader([
                            CustomTableCell(text: "اسم القسم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "وصف القسم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "عدد الكتب في القسم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "", isIcon: true),
                            CustomTableCell(text: "", isIcon: true),
                          ]),
                          // محتوى الجدول
                          ...filteredSections.asMap().entries.map((entry) {
                            final index = entry.key;
                            final section = entry.value;
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: section['title'],),
                                CustomTableCell(text: section['description'],),
                                CustomTableCell(text: section['booksCount'].toString(),),
                                CustomTableCell(
                                  isIcon: true,
                                  child: IconButton(
                                    icon: const Icon(Icons.visibility, color: ConstColors.orange),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => SectionBooksScreen(sectionTitle: section['title']),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                CustomTableCell(
                                  isIcon: true,
                                  child: IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _deleteSection(index),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}