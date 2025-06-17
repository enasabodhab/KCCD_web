import 'package:flutter/material.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';

class AdminManagementScreen extends StatefulWidget {

  AdminManagementScreen({super.key});

  @override
  State<AdminManagementScreen> createState() => _AdminManagementScreenState();
}

class _AdminManagementScreenState extends State<AdminManagementScreen> {
  final List<Map<String, String>> managers = List.generate(
    30,
        (index) => {
      "name": "مدير رقم ${index + 1}",
      "email": "manager${index + 1}@example.com",
      "role": "برنامج الكفالة ",
      "status": "نشط",
    },
  );

  final List<String> allPrograms = [
    "الكفالة",
    "دورات الكبار",
    "دورات الصغار",
    "المتطوعين",
    "المكتبة",
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("إدارة المديرين"),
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
                        width: 900,
                        child: buildCustomTableHeader(
                          [
                            CustomTableCell(text: "الاسم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "البريد الإلكتروني", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "البرنامج", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "", isIcon: true),
                          ],
                        ),
                      ),
                      const SizedBox(height: 7),
                      SizedBox(
                        width: 900,
                        height: screenHeight * 0.74,
                        child: ListView.builder(
                          itemCount: managers.length,
                          itemBuilder: (context, index) {
                            final manager = managers[index];
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: manager['name'] ?? ""),
                                CustomTableCell(text: manager['email'] ?? ""),
                                CustomTableCell(text: manager['role'] ?? ""),
                                CustomTableCell(text: manager['status'] ?? ""),
                                CustomTableCell(
                                  child: IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () {
                                      // عملية الحذف
                                    },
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

              // ✅ زر "إضافة مدير جديد"
              Positioned(
                bottom: 16,
                left: 16,
                child: customButton(
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  color: ConstColors.orange,
                  onPressed: () {
                    final _formKey = GlobalKey<FormState>();
                    final nameController = TextEditingController();
                    final emailController = TextEditingController();
                    final passwordController = TextEditingController();
                    final programController = TextEditingController();
                    String? selectedProgram;

                    showCustomDialog(
                      context: context,
                      title: "إضافة مدير جديد",
                      contentBuilder: (setStateDialog) {
                        return [
                          SingleChildScrollView(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 6),
                                  Text(
                                    "يرجى إدخال اسم المدير، بريده الإلكتروني، وكلمة المرور  واختيار البرنامج.",
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                  const SizedBox(height: 40),

                                  programSelectorField(
                                    context: context,
                                    allPrograms: allPrograms,
                                    selectedProgram: selectedProgram,
                                    controller: programController,
                                    onProgramSelected: (program) {
                                      setStateDialog(() {
                                        selectedProgram = program;
                                        programController.text = program;
                                      });
                                    },
                                  ),

                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    controller: nameController,
                                    label: "الاسم الكامل",
                                    keyboardType: TextInputType.name,
                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    controller: emailController,
                                    label: "البريد الإلكتروني",
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                  const SizedBox(height: 20),
                                  buildTextFormField(
                                    controller: passwordController,
                                    label: "كلمة المرور",
                                    obscureText: true,
                                  ),
                                  const SizedBox(height: 30),
                                ],
                              ),
                            ),
                          ),
                        ];
                      },

                      primaryButtonText: "حفظ",
                      primaryButtonIcon: Icons.save,
                      primaryButtonAction: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.of(context).pop(); // إغلاق النافذة
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("تم حفظ المدير بنجاح")),
                          );
                          // تنفيذ الحفظ أو الإضافة
                        }
                      },

                      secondaryButtonText: "تجاهل",
                      secondaryButtonIcon: Icons.cancel,
                      secondaryButtonAction: () {
                        Navigator.of(context).pop(); // إغلاق النافذة فقط
                      },
                    );
                  },
                  text: "إضافة مدير جديد",
                  icon: Icons.add,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
