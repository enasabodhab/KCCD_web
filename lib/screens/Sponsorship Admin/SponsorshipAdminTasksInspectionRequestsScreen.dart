import 'package:flutter/material.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../component/dialog_component.dart';
import 'FamilyProfileScreenforSponsorshipAdminTasksInspectionRequestsScreen.dart';

class SponsorshipAdminTasksInspectionRequestsScreen extends StatefulWidget {
  const SponsorshipAdminTasksInspectionRequestsScreen({super.key});

  @override
  State<SponsorshipAdminTasksInspectionRequestsScreen> createState() =>
      _SponsorshipAdminTasksInspectionRequestsScreenState();
}

class _SponsorshipAdminTasksInspectionRequestsScreenState
    extends State<SponsorshipAdminTasksInspectionRequestsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> pendingRequests = [
    {
      "sponsor": "أحمد عبد الله",
      "sector": "دمشق - المزة",
      "volunteersCount": 3,
      "status": "معلقة"
    },
    {
      "sponsor": "ليلى صالح",
      "sector": "ريف دمشق - صحنايا",
      "volunteersCount": 2,
      "status": "معلقة"
    },
  ];

  final List<Map<String, dynamic>> inProgressRequests = [
    {
      "sponsor": "منى العلي",
      "sector": "حمص - حي النزهة",
      "volunteersCount": 4,
      "status": "قيد التنفيذ"
    },
    {
      "sponsor": "ياسر الخطيب",
      "sector": "حلب - الصالحين",
      "volunteersCount": 3,
      "status": "قيد التنفيذ"
    },
  ];

  final List<Map<String, dynamic>> completedRequests = [
    {
      "sponsor": "خالد مصطفى",
      "sector": "دمشق - البرامكة",
      "volunteersCount": 5,
      "status": "منفذة",
      "inspectionDate": "2025-07-01"
    },
    {
      "sponsor": "سارة ياسين",
      "sector": "دمشق - الميدان",
      "volunteersCount": 4,
      "status": "منفذة",
      "inspectionDate": "2025-07-05"
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }


  Widget buildPendingRequestTable() {
    return ListView.builder(
      itemCount: pendingRequests.length,
      itemBuilder: (context, index) {
        final request = pendingRequests[index];
        return buildCustomTableRow(
          cells: [
            CustomTableCell(text: request['sponsor']),
            CustomTableCell(text: request['sector']),
            CustomTableCell(text: "${request['volunteersCount']}"),
            CustomTableCell(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "معلقة",
                  style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            CustomTableCell(
              child: IconButton(
                icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                tooltip: 'عرض التفاصيل',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyFileScreen(),
                    ),
                  );
                },
              ),
              isIcon: true,
            ),
            CustomTableCell(
              child: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                tooltip: 'حذف الطلب',
                onPressed: () {
                  showCustomDialog(
                    context: context,
                    title: "تأكيد الحذف",
                    contentBuilder: (_) => const [
                      Text("هل أنت متأكد من حذف هذا الطلب؟", style: TextStyle(fontSize: 16)),
                    ],
                    primaryButtonText: "تأكيد",
                    primaryButtonIcon: Icons.check,
                    primaryButtonAction: () {
                      setState(() {
                        pendingRequests.removeAt(index);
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
              isIcon: true,
            ),
          ],
        );
      },
    );
  }

  Widget buildInProgressRequestTable() {
    return ListView.builder(
      itemCount: inProgressRequests.length,
      itemBuilder: (context, index) {
        final request = inProgressRequests[index];
        return buildCustomTableRow(
          cells: [
            CustomTableCell(text: request['sponsor']),
            CustomTableCell(text: request['sector']),
            CustomTableCell(text: "${request['volunteersCount']}"),
            CustomTableCell(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "قيد التنفيذ",
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            CustomTableCell(
              child: IconButton(
                icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                tooltip: 'عرض التفاصيل',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyFileScreen(),
                    ),
                  );
                },
              ),
              isIcon: true,
            ),
            // لا زر حذف في قيد التنفيذ (يمكنك حذف الخلية إذا تريد)
            CustomTableCell(text: ""), // خليها فارغة لو حابب
          ],
        );
      },
    );
  }

  Widget buildCompletedRequestTable() {
    return ListView.builder(
      itemCount: completedRequests.length,
      itemBuilder: (context, index) {
        final request = completedRequests[index];
        return buildCustomTableRow(
          cells: [
            CustomTableCell(text: request['sponsor']),
            CustomTableCell(text: request['sector']),
            CustomTableCell(text: "${request['volunteersCount']}"),
            CustomTableCell(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "منفذة",
                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            CustomTableCell(text: request['inspectionDate']),
            CustomTableCell(
              child: IconButton(
                icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                tooltip: 'عرض التفاصيل',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FamilyFileScreen(),
                    ),
                  );
                },
              ),
              isIcon: true,
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("طلبات الكشف"),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicatorColor: ConstColors.orange,
                labelColor: ConstColors.darkBlue,
                unselectedLabelColor: Colors.grey,
                labelPadding: const EdgeInsets.symmetric(horizontal: 20),
                indicatorPadding: const EdgeInsets.symmetric(horizontal: 10),
                tabs: const [
                  Tab(text: "المعلقة"),
                  Tab(text: "قيد التنفيذ"),
                  Tab(text: "المنفذة"),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          controller: _tabController,
          children: [
            // معلقة
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  buildCustomTableHeader([
                    CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "", isIcon: true),
                    CustomTableCell(text: "", isIcon: true),
                  ]),
                  const SizedBox(height: 8),
                  Expanded(child: buildPendingRequestTable()),
                ],
              ),
            ),

            // قيد التنفيذ
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  buildCustomTableHeader([
                    CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "", isIcon: true),
                    CustomTableCell(text: "", isIcon: true),
                  ]),
                  const SizedBox(height: 8),
                  Expanded(child: buildInProgressRequestTable()),
                ],
              ),
            ),

            // منفذة
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  buildCustomTableHeader([
                    CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "تاريخ الكشف", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "", isIcon: true),
                  ]),
                  const SizedBox(height: 8),
                  Expanded(child: buildCompletedRequestTable()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
