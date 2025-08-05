import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  List<Map<String, String>> alerts = [
    {
      'description': 'انتهاء صلاحية اشتراك أحمد العلي.',
      'date': '2025-07-10',
    },
    {
      'description': 'إضافة كتاب جديد في قسم التقنية.',
      'date': '2025-07-09',
    },
    {
      'description': 'تعديل بيانات المستخدم سارة إبراهيم.',
      'date': '2025-07-08',
    },
  ];

  void deleteAlert(int index) {
    setState(() {
      alerts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "التنبيهات",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: ConstColors.darkBlue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topRight,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildCustomTableHeader([
                    const CustomTableCell(text: 'الوصف', textColor: ConstColors.darkBlue),
                    const CustomTableCell(text: 'تاريخ التنبيه', textColor: ConstColors.darkBlue),
                    const CustomTableCell(text: ' ', textColor: ConstColors.darkBlue),
                  ]),
                  const SizedBox(height: 8),
                  ...alerts.asMap().entries.map(
                        (entry) => buildCustomTableRow(
                      cells: [
                        CustomTableCell(text: entry.value['description'] ?? ''),
                        CustomTableCell(text: entry.value['date'] ?? ''),
                        CustomTableCell(
                          child: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            tooltip: "حذف التنبيه",
                            onPressed: () => deleteAlert(entry.key),
                          ),
                        ),
                      ],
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
