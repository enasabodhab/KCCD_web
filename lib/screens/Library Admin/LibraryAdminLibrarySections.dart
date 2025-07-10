import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../component/card_component.dart';
import '../../constant/colors.dart';

class LibrarySectionsScreen extends StatelessWidget {
  const LibrarySectionsScreen({super.key});

  final List<Map<String, dynamic>> sections = const [
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
    {
      'title': 'الكتب العلمية',
      'description': 'كتب في الفيزياء والكيمياء والرياضيات.',
      'booksCount': 120,
      'subscribersCount': 45,
    },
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
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ResponsiveGridView(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: sections.map((section) {
                return SizedBox(
                  height: 270,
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
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget to simulate a responsive grid view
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

