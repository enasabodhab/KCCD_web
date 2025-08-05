import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';

class BookingRequestsScreen extends StatefulWidget {
  const BookingRequestsScreen({super.key});

  @override
  State<BookingRequestsScreen> createState() => _BookingRequestsScreenState();
}

class _BookingRequestsScreenState extends State<BookingRequestsScreen> {
  final List<Map<String, String>> borrowedBooks = [
    {
      'bookName': 'مقدمة في البرمجة',
      'section': 'علوم الحاسوب',
      'borrower': 'أحمد العلي',
      'borrowDate': '2024-07-25',
      'condition': 'جيدة',
    },
    {
      'bookName': 'التحليل العددي',
      'section': 'الرياضيات',
      'borrower': 'سارة إبراهيم',
      'borrowDate': '2024-07-26',
      'condition': 'سيئة',
    },
    {
      'bookName': 'مبادئ المحاسبة',
      'section': 'الاقتصاد',
      'borrower': 'ليلى حسن',
      'borrowDate': '2024-07-27',
      'condition': 'جيدة',
    },
  ];

  void _showReturnDialog(int index) {
    String selectedCondition = borrowedBooks[index]['condition'] ?? 'جيدة';

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: 350,    // تحكم بالعرض
              height: 250,   // تحكم بالارتفاع
              child: StatefulBuilder(
                builder: (context, setStateDialog) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          'عدل الحالة الفيزيائية للكتاب',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ConstColors.darkBlue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'يرجى اختيار الحالة الجديدة للكتاب:',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          value: selectedCondition,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'الحالة',
                          ),
                          items: ['جيدة', 'سيئة'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setStateDialog(() {
                              selectedCondition = newValue!;
                            });
                          },
                        ),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.close,color: ConstColors.white,),
                              label: const Text('إلغاء',style: TextStyle(color:ConstColors.white),),
                              style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  borrowedBooks[index]['condition'] = selectedCondition;
                                  borrowedBooks.removeAt(index); // استعادة الكتاب
                                });
                                Navigator.of(context).pop();
                              },
                              icon: const Icon(Icons.save,color: ConstColors.white,),
                              label: const Text('حفظ',style: TextStyle(color:ConstColors.white),),
                              style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "الكتب المستعارة",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: ConstColors.darkBlue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topRight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                double tableWidth = constraints.maxWidth > 1000 ? 1000 : constraints.maxWidth;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: tableWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildCustomTableHeader([
                          const CustomTableCell(text: 'اسم الكتاب', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'القسم', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'اسم المستعير', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'تاريخ الاستعارة', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'حالة الكتاب', textColor: ConstColors.darkBlue),
                          const CustomTableCell(isIcon: true),
                        ]),
                        const SizedBox(height: 8),
                        ...borrowedBooks.asMap().entries.map((entry) {
                          final index = entry.key;
                          final book = entry.value;
                          return buildCustomTableRow(
                            cells: [
                              CustomTableCell(text: book['bookName'] ?? ''),
                              CustomTableCell(text: book['section'] ?? ''),
                              CustomTableCell(text: book['borrower'] ?? ''),
                              CustomTableCell(text: book['borrowDate'] ?? ''),
                              CustomTableCell(text: book['condition'] ?? ''),
                              CustomTableCell(
                                isIcon: true,
                                child: Tooltip(
                                  message: 'استعادة الكتاب',
                                  child: IconButton(
                                    icon: const Icon(Icons.undo, color: ConstColors.orange),
                                    onPressed: () => _showReturnDialog(index),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
