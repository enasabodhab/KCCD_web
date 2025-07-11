import 'package:flutter/material.dart';
import '../../constant/colors.dart';
import '../../component/card_component.dart';
import '../../component/dialog_component.dart'; // تأكد من استيراد الديالوج

class SectionBooksScreen extends StatefulWidget {
  final String sectionTitle;

  const SectionBooksScreen({
    super.key,
    required this.sectionTitle,
  });

  @override
  State<SectionBooksScreen> createState() => _SectionBooksScreenState();
}

class _SectionBooksScreenState extends State<SectionBooksScreen> {
  List<Map<String, String>> books = [];

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    books = _generateBooksForSection(widget.sectionTitle);
  }

  List<Map<String, String>> _generateBooksForSection(String section) {
    return List.generate(8, (index) {
      return {
        'title': '$section - كتاب ${index + 1}',
        'description': 'وصف افتراضي للكتاب ${index + 1} في $section',
        'isReserved': index % 3 == 0 ? 'true' : 'false',
        'reservedBy': index % 3 == 0 ? 'مستخدم $index' : '',
      };
    });
  }

  void _showAddBookDialog() {
    titleController.clear();
    descController.clear();

    showCustomDialog(
      context: context,
      title: 'إضافة كتاب جديد',
      customWidth: 400,
      customHeight: 350,
      contentBuilder: (setStateDialog) => [
        inputField(label: 'اسم الكتاب', controller: titleController),
        inputField(label: 'وصف الكتاب', controller: descController),
      ],
      primaryButtonText: 'إضافة',
      primaryButtonIcon: Icons.add,
      primaryButtonAction: () {
        setState(() {
          books.add({
            'title': titleController.text,
            'description': descController.text,
            'isReserved': 'false',
            'reservedBy': '',
          });
        });
        Navigator.of(context).pop();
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
          backgroundColor: ConstColors.darkBlue,
          title: Text(
            'كتب قسم: ${widget.sectionTitle}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              onPressed: _showAddBookDialog,
              icon: const Icon(Icons.add),
              tooltip: 'إضافة كتاب جديد',
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3 / 3,
            ),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              final isReserved = book['isReserved']?.toLowerCase() == 'true';
              final reservedBy = book['reservedBy'] ?? 'غير معروف';

              return buildCustomCard(
                icon: Icons.book,
                iconSize: 36,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book['title'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: ConstColors.darkBlue,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      book['description'] ?? '',
                      style: const TextStyle(fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'الحالة: ${isReserved ? "محجوز" : "متاح"}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isReserved ? Colors.red : Colors.green,
                      ),
                    ),
                    if (isReserved)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'بواسطة: $reservedBy',
                          style: const TextStyle(fontSize: 12, color: Colors.black54),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
