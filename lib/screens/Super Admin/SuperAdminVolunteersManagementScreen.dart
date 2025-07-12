import 'package:flutter/material.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class SuperAdminVolunteersManagementScreen extends StatefulWidget {
  const SuperAdminVolunteersManagementScreen({super.key});

  @override
  State<SuperAdminVolunteersManagementScreen> createState() =>
      _SuperAdminVolunteersManagementScreenState();
}

class _SuperAdminVolunteersManagementScreenState
    extends State<SuperAdminVolunteersManagementScreen> {
  final List<Map<String, dynamic>> volunteers = [
    {
      "name": "ليلى أحمد",
      "program": "برنامج المتطوعين",
      "completedTasks": 5,
      "hoursWorked": 12
    },
    {
      "name": "محمد صالح",
      "program": "برنامج كفالة طالب علم",
      "completedTasks": 3,
      "hoursWorked": 7
    },
    {
      "name": "خالد عبد الله",
      "program": "برنامج المكتبة",
      "completedTasks": 8,
      "hoursWorked": 20
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("عرض المتطوعين"),
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8),
          child: Stack(
            children: [
              Positioned(
                right: 16,
                top: 10,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    children: [
                      // ضبط الهيدر بنفس عرض الجدول (1000)
                      SizedBox(
                        width: 1000,
                        child: buildCustomTableHeader([
                          CustomTableCell(
                              text: "اسم المتطوع",
                              textColor: ConstColors.darkBlue),
                          CustomTableCell(
                              text: "البرنامج", textColor: ConstColors.darkBlue),
                          CustomTableCell(
                              text: "عدد المهام المنفذة",
                              textColor: ConstColors.darkBlue),
                          CustomTableCell(
                              text: "عدد ساعات العمل",
                              textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "", isIcon: true), // عرض التفاصيل
                          CustomTableCell(text: "", isIcon: true), // حذف
                        ]),
                      ),
                      const SizedBox(height: 7),
                      SizedBox(
                        width: 1000,
                        height: screenHeight * 0.74,
                        child: ListView.builder(
                          itemCount: volunteers.length,
                          itemBuilder: (context, index) {
                            final volunteer = volunteers[index];
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: volunteer['name'] ?? ""),
                                CustomTableCell(text: volunteer['program'] ?? ""),
                                CustomTableCell(
                                    text: "${volunteer['completedTasks']}"),
                                CustomTableCell(
                                    text: "${volunteer['hoursWorked']}"),
                                // عرض التفاصيل
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'عرض التفاصيل',
                                    child: IconButton(
                                      icon: const Icon(Icons.info,
                                          color: ConstColors.orange),
                                      onPressed: () {
                                        showCustomDialog(
                                          context: context,
                                          title: "تفاصيل المتطوع",
                                          contentBuilder: (_) => [
                                            Text(
                                              "الاسم: ${volunteer['name']}",
                                              style:
                                              const TextStyle(fontSize: 16),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              "البرنامج: ${volunteer['program']}",
                                              style:
                                              const TextStyle(fontSize: 16),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              "عدد المهام المنفذة: ${volunteer['completedTasks']}",
                                              style:
                                              const TextStyle(fontSize: 16),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              "عدد ساعات العمل: ${volunteer['hoursWorked']}",
                                              style:
                                              const TextStyle(fontSize: 16),
                                            ),
                                          ],
                                          primaryButtonText: "إغلاق",
                                          primaryButtonIcon: Icons.close,
                                          primaryButtonAction: () {
                                            Navigator.of(context).pop();
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                  isIcon: true,
                                ),
                                // حذف
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'حذف المتطوع',
                                    child: IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () {
                                        showCustomDialog(
                                          context: context,
                                          title: "تأكيد الحذف",
                                          contentBuilder: (_) => [
                                            const Text(
                                              "هل أنت متأكد من حذف هذا المتطوع؟",
                                              style: TextStyle(fontSize: 16),
                                            ),
                                          ],
                                          primaryButtonText: "تأكيد",
                                          primaryButtonIcon: Icons.check,
                                          primaryButtonAction: () {
                                            setState(() {
                                              volunteers.removeAt(index);
                                            });
                                            Navigator.of(context).pop();
                                          },
                                          secondaryButtonText: "إلغاء",
                                          secondaryButtonIcon: Icons.cancel,
                                          secondaryButtonAction: () {
                                            Navigator.of(context).pop();
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                  isIcon: true,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
