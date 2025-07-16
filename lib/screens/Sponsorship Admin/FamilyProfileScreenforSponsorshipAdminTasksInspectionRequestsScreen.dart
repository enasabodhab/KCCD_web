import 'package:flutter/material.dart';
import '../../component/card_component.dart';
import '../../component/button_component.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'SponsorshipAdminEditFamilyInformationScreen.dart';

class FamilyFileScreen extends StatefulWidget {
  const FamilyFileScreen({super.key});

  @override
  State<FamilyFileScreen> createState() => _FamilyFileScreenState();
}

class _FamilyFileScreenState extends State<FamilyFileScreen> {
  // قائمة المتطوعين
  List<Map<String, String>> volunteers = [
    {
      'name': 'محمد علي',
      'sector': 'دمشق - المزة',
      'gender': 'ذكر',
    },
    {
      'name': 'سارة حسن',
      'sector': 'ريف دمشق - صحنايا',
      'gender': 'أنثى',
    },
  ];

  void deleteVolunteer(int index) {
    setState(() {
      volunteers.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("ملف العائلة", style: TextStyle(fontSize: 20)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              // ✅ معلومات العائلة + التواصل والوصي
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: buildInfoCard(
                      title: ConstStrings.FamilyInformation,
                      icon: Icons.family_restroom,
                      children: [
                        buildInfoRow(Icons.person, ConstStrings.MotherName, "رانيا الطير"),
                        buildInfoRow(Icons.family_restroom, ConstStrings.MaritalStatus, "أرملة"),
                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfMother, "جيدة"),
                        buildInfoRow(Icons.numbers, ConstStrings.NationalIDforMother, "0987654321"),
                        buildInfoRow(Icons.person, ConstStrings.FatherName, "محمد العبد الله"),
                        buildInfoRow(Icons.heart_broken_outlined, ConstStrings.healthStatuOfFather, "جيدة"),
                        buildInfoRow(Icons.numbers, ConstStrings.NationalIDforFather, "1234567890"),
                        buildInfoRow(Icons.child_care, "عدد الأطفال", "5"),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: [
                        buildInfoCard(
                          title: ConstStrings.ContactInformation,
                          icon: Icons.phone,
                          children: [
                            buildInfoRow(Icons.phone, ConstStrings.landlinePhoneNumber, "12345"),
                            buildInfoRow(Icons.call, ConstStrings.mobileNumberOfGuardian, "09876543"),
                          ],
                        ),
                        const SizedBox(height: 20),
                        buildInfoCard(
                          title: ConstStrings.ProviderAndGuardianInformation,
                          icon: Icons.people_outline,
                          children: [
                            buildInfoRow(Icons.person, ConstStrings.Provider, "أحمد العبد الله"),
                            buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship, "عم"),
                            buildInfoRow(Icons.person, ConstStrings.Guardian, "أحمد العبد الله"),
                            buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship, "عم"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ✅ معلومات السكن
              buildInfoCard(
                title: ConstStrings.HousingInformation,
                icon: Icons.house,
                children: [
                  buildInfoRow(Icons.location_on, ConstStrings.PlaceOfResidence, "الكسوة - الشارع العام"),
                  buildInfoRow(Icons.location_on, ConstStrings.sector, "2"),
                  buildInfoRow(Icons.house_outlined, ConstStrings.HousingStatus, "جيدة"),
                  buildInfoRow(Icons.house_outlined, ConstStrings.NatureHfHousing, "إيجار"),
                ],
              ),

              const SizedBox(height: 20),

              // ✅ جدول المتطوعين
              buildInfoCard(
                title: 'المتطوعين لهذه المهمة',
                icon: Icons.volunteer_activism,
                children: [
                  Table(
                    border: TableBorder.all(color: Colors.grey.shade300),
                    columnWidths: const {
                      0: FlexColumnWidth(3),
                      1: FlexColumnWidth(3),
                      2: FlexColumnWidth(2),
                      3: FlexColumnWidth(1),
                    },
                    children: [
                      TableRow(
                        decoration: BoxDecoration(color: ConstColors.darkBlue.withOpacity(0.1)),
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text('اسم المتطوع', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text('القطاع', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text('الجنس', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text('حذف', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      ...volunteers.asMap().entries.map((entry) {
                        int idx = entry.key;
                        Map<String, String> volunteer = entry.value;
                        return TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(volunteer['name'] ?? ''),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(volunteer['sector'] ?? ''),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(volunteer['gender'] ?? ''),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                tooltip: 'حذف المتطوع',
                                onPressed: () => deleteVolunteer(idx),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ✅ زر تم التحقق خارج بطاقة المتطوعين
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                  onPressed: () {
                    // وظيفة التحقق هنا
                  },
                  child: const Text('تم التحقق'),
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}
