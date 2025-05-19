import 'package:flutter/material.dart';

class EditFamilyScreen extends StatefulWidget {
  const EditFamilyScreen({super.key});

  @override
  State<EditFamilyScreen> createState() => _EditFamilyScreenState();
}

class _EditFamilyScreenState extends State<EditFamilyScreen> {
  // ✅ بيانات العائلة
  final TextEditingController motherName = TextEditingController(text: "نسرين محمد");
  final TextEditingController fatherName = TextEditingController(text: "محمد العبد الله");
  final TextEditingController provider = TextEditingController(text: "ربيع");
  final TextEditingController health = TextEditingController(text: "مريض");
  final TextEditingController maritalStatus = TextEditingController(text: "مطلقة");
  final TextEditingController kinship = TextEditingController(text: "عم");

  // ✅ بيانات التواصل والسكن
  final TextEditingController guardian = TextEditingController(text: "محمد");
  final TextEditingController phone = TextEditingController(text: "098898989");
  final TextEditingController address = TextEditingController(text: "الكسوة - الشارع العام");
  final TextEditingController housingStatus = TextEditingController(text: "جيدة");
  final TextEditingController housingNature = TextEditingController(text: "إيجار");

  // ✅ بيانات الأطفال
  List<Map<String, TextEditingController>> childrenControllers = [];

  @override
  void initState() {
    super.initState();

    // مثال على 3 أطفال
    final exampleChildren = [
      {
        'name': 'أحمد',
        'age': '10',
        'grade': 'الخامس',
        'type': 'داخلية',
        'clothes': '100.000',
        'stationery': '100.000',
        'training': '100.000',
        'other': '100.000',
      },
    ];

    childrenControllers = exampleChildren.map((child) {
      return {
        for (var key in child.keys)
          key: TextEditingController(text: child[key])
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تعديل بيانات العائلة"),
        backgroundColor: Colors.teal,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text("معلومات العائلة", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildField("اسم الأم", motherName),
              _buildField("اسم الأب", fatherName),
              _buildField("المعيل", provider),
              _buildField("الحالة الاجتماعية", maritalStatus),
              _buildField("الحالة الصحية", health),
              _buildField("صلة القرابة", kinship),

              const SizedBox(height: 20),
              const Text("معلومات السكن والتواصل", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _buildField("الوصي", guardian),
              _buildField("رقم التواصل", phone),
              _buildField("مكان السكن", address),
              _buildField("حالة السكن", housingStatus),
              _buildField("طبيعة السكن", housingNature),

              const SizedBox(height: 20),
              const Text("الأطفال", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ...childrenControllers.asMap().entries.map((entry) {
                final index = entry.key;
                final child = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        _buildField("الاسم", child['name']!),
                        _buildField("العمر", child['age']!),
                        _buildField("الصف", child['grade']!),
                        _buildField("نوع الكفالة", child['type']!),
                        _buildField("اللباس", child['clothes']!),
                        _buildField("القرطاسية", child['stationery']!),
                        _buildField("الدورات", child['training']!),
                        _buildField("توزيعات أخرى", child['other']!),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  // تنفيذي عند الحفظ
                  print("تم الحفظ");
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.save),
                label: const Text("حفظ التعديلات"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
