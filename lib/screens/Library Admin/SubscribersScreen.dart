import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SubscribersScreen extends StatefulWidget {
  const SubscribersScreen({super.key});

  @override
  State<SubscribersScreen> createState() => _SubscribersScreenState();
}

class _SubscribersScreenState extends State<SubscribersScreen> {
  final List<Map<String, String>> subscribers = [
    {
      'name': 'أحمد العلي',
      'type': 'مكفول',
      'startDate': '2024-01-01',
      'endDate': '2024-12-31',
    },
    {
      'name': 'سارة إبراهيم',
      'type': 'متطوع',
      'startDate': '2024-05-15',
      'endDate': '2025-05-14',
    },
    {
      'name': 'ليلى حسن',
      'type': 'مستخدم عادي',
      'startDate': '2023-09-01',
      'endDate': '2024-08-31',
    },
  ];

  void _renewSubscription(int index) {
    setState(() {
      subscribers[index]['startDate'] = '2025-01-01';
      subscribers[index]['endDate'] = '2025-12-31';
    });
  }

  void _deleteSubscriber(int index) {
    setState(() {
      subscribers.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "قائمة المشتركين",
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
                double tableWidth = constraints.maxWidth > 900 ? 900 : constraints.maxWidth;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: tableWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildCustomTableHeader([
                          const CustomTableCell(text: 'اسم المشترك', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'نوع المشترك', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'تاريخ البداية', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'تاريخ النهاية', textColor: ConstColors.darkBlue),
                          const CustomTableCell(isIcon: true),
                          const CustomTableCell(isIcon: true),
                        ]),
                        const SizedBox(height: 8),
                        ...subscribers.asMap().entries.map(
                              (entry) {
                            final index = entry.key;
                            final subscriber = entry.value;
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: subscriber['name'] ?? ''),
                                CustomTableCell(text: subscriber['type'] ?? ''),
                                CustomTableCell(text: subscriber['startDate'] ?? ''),
                                CustomTableCell(text: subscriber['endDate'] ?? ''),
                                CustomTableCell(
                                  isIcon: true,
                                  child: Tooltip(
                                    message: 'تجديد الاشتراك',
                                    child: IconButton(
                                      icon: const Icon(Icons.refresh, color: Colors.orange),
                                      onPressed: () => _renewSubscription(index),
                                    ),
                                  ),
                                ),
                                CustomTableCell(
                                  isIcon: true,
                                  child: Tooltip(
                                    message: 'حذف المشترك',
                                    child: IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => _deleteSubscriber(index),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ).toList(),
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
