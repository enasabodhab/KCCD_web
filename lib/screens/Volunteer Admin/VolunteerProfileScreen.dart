import 'package:flutter/material.dart';
import 'package:kccd_web/constant/colors.dart'; // تأكد من تعديل المسار حسب مشروعك

class VolunteerProfileScreen extends StatelessWidget {
  final String name = "أحمد محمد";
  final String email = "ahmed@gmail.com";
  final String phone = "0987654321";
  final String sector = " 1";
  final String qualifications =
      "بكالوريوس في علوم الحاسوب, ماجستير في الذكاء الاصطناعي";
  final String skills = "برمجة Flutter, إدارة المشاريع, التصميم الجرافيكي";
  final String address = "دمشق - المزة - شارع الجامعة";
  final String experiences =
      "مطور Flutter في شركة X (2020-2022)\nمدير مشاريع في شركة Y (2022-2023)";
  final String volunteerField = "دورات الكبار";

  const VolunteerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> taskData = [
      {
        "name": "تدريب على البرمجة",
        "type": "عام ",
        "date": "2024-06-15",
      },
      {
        "name": "توزيع مساعدات",
        "type": " عام",
        "date": "2024-05-20",
      },
      {
        "name": "كشف عائلة ",
        "type": "كشف",
        "date": "2024-04-10",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text("الملف الشخصي"),
        centerTitle: true,
        backgroundColor: ConstColors.darkBlue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              // البطاقات الرئيسية
              Row(
                children: [
                  Expanded(
                    child: _buildInfoCard(
                      title: "المعلومات الأساسية",
                      icon: Icons.person,
                      children: [
                        _buildInfoRow(Icons.person, "الاسم", name),
                        _buildInfoRow(Icons.email, "البريد الإلكتروني", email),
                        _buildInfoRow(Icons.phone, "رقم الهاتف", phone),
                        _buildInfoRow(Icons.work, "القطاع", sector),
                        _buildInfoRow(Icons.work, "القطاع", sector),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        _buildInfoCard(
                          title: "المؤهلات الدراسية",
                          icon: Icons.school,
                          children: [
                            _buildInfoRow(Icons.library_books, "المؤهلات", qualifications),
                          ],
                        ),
                        const SizedBox(height: 20),

                        _buildInfoCard(
                          title: "معلومات إضافية",
                          icon: Icons.info,
                          children: [
                            _buildInfoRow(Icons.home, "عنوان السكن", address),
                            _buildInfoRow(
                                Icons.volunteer_activism, "المجال التطوعي", volunteerField),
                          ],
                        ),
                      ],

                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              _buildInfoCard(
                title: "المهارات والخبرات",
                icon: Icons.star,
                children: [
                  _buildInfoRow(Icons.build, "المهارات", skills),
                  _buildInfoRow(
                      Icons.work_history, "الخبرات السابقة", experiences),
                ],
              ),

              const SizedBox(height: 16),

              const SizedBox(height: 32),
              Text(
                "المهام التطوعية المنجزة",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ConstColors.darkBlue,
                ),
              ),
              const SizedBox(height: 12),

              GridView.builder(
                shrinkWrap: true, // ضروري لأنه داخل ScrollView
                physics: NeverScrollableScrollPhysics(), // لمنع Scroll داخلي
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 1,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.5,
                ),
                itemCount: taskData.length,
                itemBuilder: (context, index) {
                  final task = taskData[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task["name"] ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.category, size: 16, color: ConstColors.orange),
                              const SizedBox(width: 4),
                              Text(task["type"] ?? ""),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.date_range, size: 16, color: ConstColors.orange),
                              const SizedBox(width: 4),
                              Text(task["date"] ?? ""),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // صورة الملف الشخصي

  // بطاقة المعلومات
  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: ConstColors.orange),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ConstColors.darkBlue,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  // صف معلومات فردي
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: ConstColors.darkBlue),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
