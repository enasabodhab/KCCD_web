import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class Alert {
  final String id;
  final String description;
  final String date;
  final String program;
  final String responsiblePerson;

  Alert({
    required this.id,
    required this.description,
    required this.date,
    required this.program,
    required this.responsiblePerson,
  });
}

class AlertViewScreen extends StatefulWidget {
  const AlertViewScreen({super.key});

  @override
  State<AlertViewScreen> createState() => _AlertViewScreenState();
}

class _AlertViewScreenState extends State<AlertViewScreen> {
  List<Alert> alerts = [];
  bool isLoading = true;
  int itemsToShow = 5; // يمكنك تغيير هذا الرقم للتحكم بعدد العناصر المعروضة

  @override
  void initState() {
    super.initState();
    // Simulate loading data
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        alerts = [
          Alert(
            id: '1',
            description: 'إنهاء مهمة كشف ',
            date: '2023-10-15',
            program: 'برنامج المتطوعين',
            responsiblePerson: 'أحمد محمد',
          ),
          Alert(
            id: '2',
            description: 'اخذ حضور الطلاب',
            date: '2023-10-20',
            program: 'برنامج دورات الكبار',
            responsiblePerson: 'سارة عبدالله',
          ),
          Alert(
            id: '3',
            description: 'اضافة صنف جديد',
            date: '2023-10-25',
            program: 'برنامج المكتبة',
            responsiblePerson: 'خالد سالم',
          ),
          Alert(
            id: '4',
            description: 'توزيع حقائب',
            date: '2023-11-01',
            program: 'برنامج كفالة طالب علم فقير',
            responsiblePerson: 'ليلى أحمد',
          ),
          Alert(
            id: '5',
            description: 'إصدار كشف عائلي ',
            date: '2023-11-05',
            program: 'برنامج المتطوعين',
            responsiblePerson: 'محمد علي',
          ),
          Alert(
            id: '6',
            description: ' اخذ حضور ',
            date: '2023-11-10',
            program: 'برنامج دورات الصغار',
            responsiblePerson: 'نورا خالد',
          ),
        ];
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final displayedAlerts = itemsToShow > 0
        ? alerts.take(itemsToShow).toList()
        : alerts;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("عرض التنبيهات",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),

          automaticallyImplyLeading: false,

        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // جدول التنبيهات
              Expanded(
                child: isLoading
                    ? Center(child: CircularProgressIndicator(color: ConstColors.darkBlue))
                    : displayedAlerts.isEmpty
                    ? Center(
                  child: Text(
                    'لا يوجد تنبيهات لعرضها',
                    style: TextStyle(
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      fontSize: 18,
                    ),
                  ),
                )
                    : SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        // رأس الجدول
                        buildCustomTableHeader(
                          [
                            CustomTableCell(
                              child: Text(
                                "وصف التنبيه",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),

                            ),
                      //      const SizedBox(width: 12),
                            CustomTableCell(
                              child: Text(
                                "التاريخ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),

                            ),
                            CustomTableCell(
                              child: Text(
                                "البرنامج",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),

                            ),
                            CustomTableCell(
                              child: Text(
                                "المسؤول",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // محتوى الجدول
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: displayedAlerts.length,
                          itemBuilder: (context, index) {
                            final alert = displayedAlerts[index];
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(
                                  text: alert.description,

                                ), // const SizedBox(width: 12),
                                CustomTableCell(
                                  text: alert.date,

                                ),
                                CustomTableCell(
                                  text: alert.program,

                                ),
                                CustomTableCell(
                                  text: alert.responsiblePerson,


                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Pagination controls (if needed)

            ],
          ),
        ),
      ),
    );
  }
}