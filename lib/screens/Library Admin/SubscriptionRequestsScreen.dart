import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SubscriptionRequestsScreen extends StatefulWidget {
  const SubscriptionRequestsScreen({super.key});

  @override
  State<SubscriptionRequestsScreen> createState() => _SubscriptionRequestsScreenState();
}

class _SubscriptionRequestsScreenState extends State<SubscriptionRequestsScreen> {
  final List<Map<String, String>> subscribers = [
    {
      'name': 'أحمد العلي',
      'type': 'مكفول',
      'requestDate': '2024-07-25',
      'expiryDate': '2024-07-28',
    },
    {
      'name': 'سارة إبراهيم',
      'type': 'متطوع',
      'requestDate': '2024-07-26',
      'expiryDate': '2024-07-29',
    },
    {
      'name': 'ليلى حسن',
      'type': 'مستخدم عادي',
      'requestDate': '2024-07-27',
      'expiryDate': '2024-07-30',
    },
  ];

  void _deleteSubscriber(int index) {
    setState(() {
      subscribers.removeAt(index);
    });
  }

  void _acceptSubscriber(int index) {
    final acceptedUser = subscribers[index];
    // هنا يمكنك تنفيذ منطق القبول مثل إضافته لقائمة المشتركين الرسميين مثلاً
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم قبول الطلب للمستخدم: ${acceptedUser['name']}')),
    );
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
            "طلبات الاشتراك",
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
                double tableWidth = constraints.maxWidth > 1050 ? 1050 : constraints.maxWidth;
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
                          const CustomTableCell(text: 'تاريخ إرسال الطلب', textColor: ConstColors.darkBlue),
                          const CustomTableCell(text: 'انتهاء صلاحية الطلب', textColor: ConstColors.darkBlue),
                          const CustomTableCell(isIcon: true), // زر القبول
                          const CustomTableCell(isIcon: true), // زر الحذف
                        ]),
                        const SizedBox(height: 8),
                        ...subscribers.asMap().entries.map((entry) {
                          final index = entry.key;
                          final subscriber = entry.value;
                          return buildCustomTableRow(
                            cells: [
                              CustomTableCell(text: subscriber['name'] ?? ''),
                              CustomTableCell(text: subscriber['type'] ?? ''),
                              CustomTableCell(text: subscriber['requestDate'] ?? ''),
                              CustomTableCell(text: subscriber['expiryDate'] ?? ''),
                              CustomTableCell(
                                isIcon: true,
                                child: Tooltip(
                                  message: 'قبول الطلب',
                                  child: IconButton(
                                    icon: const Icon(Icons.check_circle, color: Colors.green),
                                    onPressed: () => _acceptSubscriber(index),
                                  ),
                                ),
                              ),
                              CustomTableCell(
                                isIcon: true,
                                child: Tooltip(
                                  message: 'حذف الطلب',
                                  child: IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _deleteSubscriber(index),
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
