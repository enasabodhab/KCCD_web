import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../constant/strings.dart';
import 'VolunteerProfileScreen.dart';

class VolunteerAdminRequestsScreen extends StatefulWidget {
  @override
  State<VolunteerAdminRequestsScreen> createState() => _VolunteerAdminRequestsScreenState();
}

class _VolunteerAdminRequestsScreenState extends State<VolunteerAdminRequestsScreen> {
  final TextEditingController searchController = TextEditingController();

  // البيانات الأصلية
  final List<Map<String, dynamic>> allPeople = List.generate(12, (index) {
    return {
      'name': 'محمد أحمد ${index + 1}',
      'program': ['كفالة', 'عام', 'كبار', 'صغار'][index % 4],
      'gender': index % 2 == 0 ? 'ذكر' : 'أنثى',
    };
  });

  // قائمة تظهر بعد التصفية
  List<Map<String, dynamic>> filteredPeople = [];

  @override
  void initState() {
    super.initState();
    filteredPeople = allPeople; // بدايةً عرض الكل

    // الاستماع لتغييرات البحث لتصفية النتائج
    searchController.addListener(() {
      final query = searchController.text.toLowerCase();
      setState(() {
        if (query.isEmpty) {
          filteredPeople = allPeople;
        } else {
          filteredPeople = allPeople.where((person) {
            final name = person['name'].toString().toLowerCase();
            return name.contains(query);
          }).toList();
        }
      });
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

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

          // حقل البحث
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'ابحث ',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 12),
            ),
          ),

          SizedBox(height: 16),

          // عرض قائمة المتطوعين المصفاة
          Expanded(
            child: GridView.builder(
              itemCount: filteredPeople.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 250,
              ),
              itemBuilder: (context, index) {
                final person = filteredPeople[index];
                return Stack(
                  children: [
                    buildCustomCard(
                      icon: Icons.person_outline,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          labeledText("اسم المتطوع", person['name']),
                          labeledText("برنامج التطوع", person['program']),
                          labeledText("الجنس", person['gender']),
                        ],
                      ),
                    )
                        .animate()
                        .fade(delay: (100 * index).ms, duration: 300.ms)
                        .scale(begin: const Offset(0.95, 0.95)),
                    Positioned(
                      bottom: 25,
                      left: 20,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VolunteerProfileScreen(),
                            ),
                          );
                        },
                        child: const Text(ConstStrings.Details),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
