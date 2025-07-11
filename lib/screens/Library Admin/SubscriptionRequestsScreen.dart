import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../component/dialog_component.dart'; // تأكد من إضافة هذا
import '../../constant/colors.dart';

class SubscriptionRequestsScreen extends StatefulWidget {
  const SubscriptionRequestsScreen({super.key});

  @override
  State<SubscriptionRequestsScreen> createState() => _SubscriptionRequestsScreenState();
}

class _SubscriptionRequestsScreenState extends State<SubscriptionRequestsScreen> {
  final List<Map<String, String>> requests = [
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

  final TextEditingController nameController = TextEditingController();
  String selectedType = 'مكفول';
  final List<String> types = ['مكفول', 'متطوع', 'مستخدم عادي'];

  void _showAddRequestDialog() {
    nameController.clear();
    selectedType = types[0];

    showCustomDialog(
      context: context,
      title: 'إضافة طلب اشتراك جديد',
      customWidth: 400,
      customHeight: 320,
      contentBuilder: (setStateDialog) => [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'اسم المشترك',
            border: OutlineInputBorder(),
          ),
          validator: (value) =>
          value == null || value.isEmpty ? 'الحقل مطلوب' : null,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          value: selectedType,
          items: types.map((type) {
            return DropdownMenuItem<String>(
              value: type,
              child: Text(type),
            );
          }).toList(),
          onChanged: (value) {
            setStateDialog(() {
              selectedType = value ?? types[0];
            });
          },
          decoration: const InputDecoration(
            labelText: 'نوع المشترك',
            border: OutlineInputBorder(),
          ),
        ),
      ],
      primaryButtonText: 'إضافة',
      primaryButtonIcon: Icons.add,
      primaryButtonAction: () {
        if (nameController.text.trim().isNotEmpty) {
          setState(() {
            requests.add({
              'name': nameController.text.trim(),
              'type': selectedType,
            });
          });
          Navigator.of(context).pop();
        }
      },
      secondaryButtonText: 'إلغاء',
      secondaryButtonIcon: Icons.close,
      secondaryButtonAction: () => Navigator.of(context).pop(),
    );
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
          actions: [
            IconButton(
              onPressed: _showAddRequestDialog,
              icon: const Icon(Icons.add),
              tooltip: 'إضافة طلب اشتراك',
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topRight,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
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
                                // منطق الرفض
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
        ),
      ),
    );
  }
}
