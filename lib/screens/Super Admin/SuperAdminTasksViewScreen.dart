import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class TasksManagementScreen extends StatefulWidget {
  const TasksManagementScreen({super.key});

  @override
  State<TasksManagementScreen> createState() => _TasksManagementScreenState();
}

class _TasksManagementScreenState extends State<TasksManagementScreen> {
  final List<Map<String, String>> tasks = [
    {
      "taskName": "مراجعة التقارير",
      "description": "مراجعة تقارير المشروع الشهري",
      "program": "برنامج المتطوعين",
      "status": "معلقة"
    },
    {
      "taskName": "إعداد المواد التدريبية",
      "description": "تحضير مواد دورة البرمجة",
      "program": "برنامج دورات الكبار",
      "status": "منفذة"
    },
    {
      "taskName": "تنظيم الفعاليات",
      "description": "تنسيق جدول الفعاليات القادمة",
      "program": "برنامج المكتبة",
      "status": "يتم تنفيذها"
    },
  ];

  Color getStatusColor(String? status) {
    switch (status) {
      case "معلقة":
        return Colors.orange;
      case "منفذة":
        return Colors.green;
      case "يتم تنفيذها":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("عرض المهام"),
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
                      SizedBox(
                        width: 1000, // نفس عرض جدول المتطوعين
                        child: buildCustomTableHeader([
                          CustomTableCell(text: "اسم المهمة", textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "الوصف", textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "البرنامج", textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                          CustomTableCell(text: "", isIcon: true), // مثلاً عرض التفاصيل
                          CustomTableCell(text: "", isIcon: true), // حذف المهمة
                        ]),
                      ),
                      const SizedBox(height: 7),
                      SizedBox(
                        width: 1000,
                        height: screenHeight * 0.74,
                        child: ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: task['taskName'] ?? ""),
                                CustomTableCell(text: task['description'] ?? ""),
                                CustomTableCell(text: task['program'] ?? ""),
                                CustomTableCell(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: getStatusColor(task['status']).withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      task['status'] ?? "",
                                      style: TextStyle(
                                        color: getStatusColor(task['status']),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                // عرض التفاصيل (أيقونة info)
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'عرض التفاصيل',
                                    child: IconButton(
                                      icon: const Icon(Icons.info, color: ConstColors.orange),
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text('تفاصيل المهمة'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text("اسم المهمة: ${task['taskName']}"),
                                                Text("الوصف: ${task['description']}"),
                                                Text("البرنامج: ${task['program']}"),
                                                Text("الحالة: ${task['status']}"),
                                              ],
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Navigator.pop(context),
                                                child: const Text('إغلاق'),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  isIcon: true,
                                ),
                                // حذف المهمة (أيقونة delete)
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'حذف المهمة',
                                    child: IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) => AlertDialog(
                                            title: const Text('تأكيد الحذف'),
                                            content: const Text('هل أنت متأكد من حذف هذه المهمة؟'),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  setState(() {
                                                    tasks.removeAt(index);
                                                  });
                                                  Navigator.pop(context);
                                                },
                                                child: const Text('تأكيد'),
                                              ),
                                              TextButton(
                                                onPressed: () => Navigator.pop(context),
                                                child: const Text('إلغاء'),
                                              ),
                                            ],
                                          ),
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
