import 'package:flutter/material.dart';

import '../../component/components.dart';
import '../../constant/colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../loginScreen.dart';

class PrioritiesScreen extends StatefulWidget {
  @override
  State<PrioritiesScreen> createState() => _PrioritiesScreenState();
}

class _PrioritiesScreenState extends State<PrioritiesScreen>
    with SingleTickerProviderStateMixin{
  TabController? _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this,
    );
    // context.read<ConsultantProfileBloc>().add(LoadProfileEvent());
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }
  final TextEditingController searchController = TextEditingController();
  List<String> selectedCategories = [];
  List<String> allCategories = ["أبناء الشهداء","أبناء يتامى","أبناء لأم مطلقة","أبناء لأب مريض ","متفرقات"];


  final List<String> filters = [ "الكل"];

  final List<String> personTypes = ["عائلات","فرد","أمهات"];
  final List<String> SponsorshipType = ["المكفولين من الجمعية","المكفولين من جهات خارجية "];

  final List<String> FamilySize = ['1', '2', '3', '4', '5', '6'];
  final List<String> classification = ["أبناء الشهداء","أبناء يتامى","أبناء لأم مطلقة","أبناء لأب مريض ","متفرقات"];

  String? SelectCategory;

  String? SelectSponsorshipType;
  String? selectedPersonType;
  String? selectedFamilySize ;
  String? selectedFilter;


  bool isSelected(String filter) => selectedFilters.contains(filter);

  List<String> selectedFilters = [];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;

    if (screenWidth >= 1200) {
      crossAxisCount = 4;
    } else if (screenWidth >= 800) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [

          buildSearchField(
            controller: searchController,
            onChanged: (value) {
            },
          ),


          SizedBox(height: 10),
          TabBar(
            controller: _tabController,
            tabs: [
              Tab(text: 'About'),
              Tab(text: 'Posts'),
            ],
            labelColor: Colors.black,
            indicatorColor: ConstColors.darkBlue,
          ),
          Expanded(
            child: TabBarView(

              controller: _tabController,
              children: [
                prioritie(),
                prioritie(),
              ],
            ),
          ),



        ],
      ),
    );


  }

Widget prioritie(){
    return Column(
      children: [
        SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 40,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [




                      buildSelectableButton(
                        context: context,
                        label: "الكل",
                        isSelected: selectedFilter == "الكل",
                        onTap: () {
                          setState(() {
                            selectedFilter = "الكل";
                          });
                        },
                      ),

                      SizedBox(width: 12),

                      buildCustomDropdown(
                        value: SelectSponsorshipType,
                        items: SponsorshipType,
                        onChanged: (val) {
                          setState(() {
                            SelectSponsorshipType = val;
                          });
                        },
                        hint: ' الأولوية ',
                      ),

                    ],
                  ),
                ),
              ),
            ),

            SizedBox(width: 10),

          ],
        ),


        SizedBox(height: 20),

        Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 300, //عرض البطاقة الثابت (تغيّره حسب ما يناسبك)
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1, // نسبة العرض إلى الارتفاع
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  buildCustomCard(

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        labeledText("اسم المعيل", "محمد أحمد"),
                        labeledText("عدد الأطفال", "3"),
                        labeledText("التصنيف", "أولوية"),
                        labeledText("الرصيد الإجمالي", "500 ل.س"),
                      ],
                    ),
                    icon:Icons.people_outline,

                  )

                      .animate()
                      .fade(delay: (100 * index).ms, duration: 300.ms)
                      .scale(begin: Offset(0.95, 0.95)),
                  Positioned(
                    bottom: 25,
                    left: 20,
                    child: TextButton(
                      onPressed: () {},
                      child: Text("تفاصيل",
                        // style: TextStyle(color:ConstColors.orange),
                      ),
                    ),
                  )
                ],
              );
            },
          ),
        ),

      ],
    )
      ;
}



}
