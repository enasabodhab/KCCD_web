import 'package:flutter/material.dart';
import '../../constant/colors.dart';

class AdultsCoursesTab extends StatefulWidget {
  const AdultsCoursesTab({super.key});

  @override
  State<AdultsCoursesTab> createState() => _AdultsCoursesTabState();
}

class _AdultsCoursesTabState extends State<AdultsCoursesTab> with TickerProviderStateMixin {
  late TabController _tabController;

  final List<String> tabTitles = [
    "برنامج الدوام",
    "الدورات",
    "أوقات الدوام",
    "المدربين",
  ];

  @override
  void initState() {
    _tabController = TabController(length: tabTitles.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ConstColors.darkBlue,
        title: const Text("دورات الكبار"),
        centerTitle: false, // ليكون العنوان على اليمين بسبب rtl
        automaticallyImplyLeading: false,

      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white, // خلفية التابات بيضاء
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: ConstColors.darkBlue,
              unselectedLabelColor: Colors.grey[500],
              indicatorColor: ConstColors.orange,
              tabs: tabTitles.map((title) => Tab(text: title)).toList(),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                Center(child: Text("محتوى برنامج الدوام")),
                Center(child: Text("محتوى الدورات")),
                Center(child: Text("محتوى أوقات الدوام")),
                Center(child: Text("محتوى المدربين")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
