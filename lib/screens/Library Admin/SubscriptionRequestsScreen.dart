import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SubscriptionRequestsScreen extends StatelessWidget {
  const SubscriptionRequestsScreen({super.key});

  final List<Map<String, String>> requests = const [
    {
      'name': 'أحمد العلي',
      'type': 'مكفول',
    },
    {
      'name': 'سارة إبراهيم',
      'type': 'متطوع',
    },
    {
      'name': 'ليلى حسن',
      'type': 'مستخدم عادي',
    },
  ];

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
          backgroundColor: ConstColors.orange,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildCustomTableHeader([
                const CustomTableCell(text: 'اسم المشترك', textColor: ConstColors.darkBlue),
                const CustomTableCell(text: 'نوع المشترك', textColor: ConstColors.darkBlue),
                const CustomTableCell(isIcon: true),
                const CustomTableCell(isIcon: true),
              ]),
              const SizedBox(height: 8),
              ...requests.map(
                    (request) => buildCustomTableRow(
                  cells: [
                    CustomTableCell(text: request['name'] ?? ''),
                    CustomTableCell(text: request['type'] ?? ''),
                    CustomTableCell(
                      isIcon: true,
                      child: Tooltip(
                        message: 'قبول الطلب',
                        child: IconButton(
                          icon: const Icon(Icons.check_circle, color: Colors.green),
                          onPressed: () {
                            // منطق القبول
                          },
                        ),
                      ),
                    ),
                    CustomTableCell(
                      isIcon: true,
                      child: Tooltip(
                        message: 'رفض الطلب',
                        child: IconButton(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          onPressed: () {
                            // منطق الحذف
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
