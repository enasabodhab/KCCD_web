import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/card_component.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';
import 'SectionBooksScreen.dart';

class LibrarySectionsScreen extends StatefulWidget {
  const LibrarySectionsScreen({super.key});

  @override
  State<LibrarySectionsScreen> createState() => _LibrarySectionsScreenState();
}

class _LibrarySectionsScreenState extends State<LibrarySectionsScreen> {
  final List<Map<String, dynamic>> sections = [
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب الأدبية',
      'description': 'روايات وقصص من الأدب العربي والعالمي.',
      'booksCount': 95,
      'subscribersCount': 70,
    },
    {
      'title': 'كتب البرمجة والتقنية',
      'description': 'لغات برمجة مثل Python، Java وFlutter.',
      'booksCount': 60,
      'subscribersCount': 30,
    },
    {
      'title': 'كتب الأطفال',
      'description': 'قصص مصورة وتعليمية للأطفال.',
      'booksCount': 80,
      'subscribersCount': 55,
    },
  ];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();


  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _showAddSectionDialog() {
    titleController.clear();
    descController.clear();

    showCustomDialog(
      context: context,
      title: 'إضافة قسم جديد',
      customWidth: 400,
      customHeight: 300,
      contentBuilder: (setStateDialog) => [
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(
            labelText: 'اسم القسم',
            border: OutlineInputBorder(),
          ),
          validator: (value) =>
          value == null || value.isEmpty ? 'الحقل مطلوب' : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: descController,
          decoration: const InputDecoration(
            labelText: 'وصف القسم',
            border: OutlineInputBorder(),
          ),
          validator: (value) =>
          value == null || value.isEmpty ? 'الحقل مطلوب' : null,
        ),
      ],
      primaryButtonText: 'إضافة',
      primaryButtonIcon: Icons.add,
      primaryButtonAction: () {
        if (_formKey.currentState!.validate()) {
          setState(() {
            sections.add({
              'title': titleController.text,
              'description': descController.text,
              'booksCount': 0,
              'subscribersCount': 0,
            });
          });
          Navigator.of(context).pop();
        }
      },
      secondaryButtonText: 'إلغاء',
      secondaryButtonIcon: Icons.close,
      secondaryButtonAction: () => Navigator.pop(context),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'أقسام المكتبة ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: ConstColors.darkBlue,
          actions: [
            IconButton(
              onPressed: _showAddSectionDialog,
              icon: const Icon(Icons.add),
              tooltip: 'إضافة قسم جديد',
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ResponsiveGridView(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: sections.map((section) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SectionBooksScreen(
                          sectionTitle: section['title'],
                        ),
                      ),
                    );
                  },
                  child: SizedBox(
                    height: 280,
                    child: buildCustomCard(
                      icon: Icons.library_books,
                      iconSize: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            section['title'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            section['description'],
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(height: 16),
                          buildInfoRow(
                            Icons.menu_book,
                            "عدد الكتب",
                            section['booksCount'].toString(),
                          ),
                          buildInfoRow(
                            Icons.people,
                            "عدد المشتركين",
                            section['subscribersCount'].toString(),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

/// نفس كودك السابق لعرض الشبكة
class ResponsiveGridView extends StatelessWidget {
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final List<Widget> children;

  const ResponsiveGridView({
    super.key,
    required this.crossAxisCount,
    required this.mainAxisSpacing,
    required this.crossAxisSpacing,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth = constraints.maxWidth;
      double itemWidth = (maxWidth - (crossAxisSpacing * (crossAxisCount - 1))) / crossAxisCount;

      return Wrap(
        spacing: crossAxisSpacing,
        runSpacing: mainAxisSpacing,
        children: children.map((child) {
          return SizedBox(
            width: itemWidth,
            child: child,
          );
        }).toList(),
      );
    });
  }
}
