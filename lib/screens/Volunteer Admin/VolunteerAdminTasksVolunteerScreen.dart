import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../component/button_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import 'VolunteerAdminTaskDetailsScreen.dart';
import 'package:flutter/material.dart' as material;

class VolunteerAdminTasksVolunteerScreen extends StatefulWidget {
  const VolunteerAdminTasksVolunteerScreen({super.key});

  @override
  State<VolunteerAdminTasksVolunteerScreen> createState() =>
      _VolunteerAdminTasksVolunteerScreenState();
}

class _VolunteerAdminTasksVolunteerScreenState
    extends State<VolunteerAdminTasksVolunteerScreen> {
  final List<Map<String, String>> stores = [];

  @override
  void initState() {
    super.initState();
    // ✅ بيانات افتراضية لمهام المتطوعين
    stores.addAll([
      {
        "name": "تنظيم فعالية ثقافية",
        "gender": "تنظيم الفعالية بالتنسيق مع الفرق التطوعية.",
        "deadline": "2025-08-01 – 18:00",
        "isAssigned": "false",
        "assignedVolunteers": "",
      },
      {
        "name": "حملة توعية صحية",
        "gender": "زيارة المدارس لنشر التوعية الصحية.",
        "deadline": "2025-08-05 – 12:00",
        "isAssigned": "true",
        "assignedVolunteers": "ليلى, محمد",
      },
      {
        "name": "جمع التبرعات",
        "gender": "جمع التبرعات للمحتاجين في رمضان.",
        "deadline": "2025-07-30 – 16:00",
        "isAssigned": "false",
        "assignedVolunteers": "",
      },
      {
        "name": "ورش عمل تقنية",
        "gender": "تنظيم ورش عمل لتعليم البرمجة للمبتدئين.",
        "deadline": "2025-08-10 – 14:00",
        "isAssigned": "true",
        "assignedVolunteers": "سارة",
      },
      {
        "name": "تنظيف الحي",
        "gender": "حملة لتنظيف الحي والمناطق العامة.",
        "deadline": "2025-08-15 – 09:00",
        "isAssigned": "false",
        "assignedVolunteers": "",
      },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: material.TextDirection.rtl,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("مهام المتطوعين"),
            automaticallyImplyLeading: false,
          ),
          body: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 600,
                    child: TabBar(
                      labelColor: ConstColors.darkBlue,
                      indicatorColor: ConstColors.darkBlue,
                      dividerColor: Colors.white,
                      tabs: const [
                        Tab(text: 'المهام المعلقة'),
                        Tab(text: 'المهام قيد التنفيذ'),
                        Tab(text: 'المهام المنفذة'),
                        Tab(text: 'المهام الملغاة'),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        buildPendingTasksTab(context),
                        Container(),
                        Container(),
                        Container(),
                      ],
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: customButton(
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  color: ConstColors.orange,
                  onPressed: () {
                    final _formKey = GlobalKey<FormState>();
                    final taskNameController = TextEditingController();
                    final taskDescriptionController = TextEditingController();
                    final deadlineController = TextEditingController();

                    showCustomDialog(
                      context: context,
                      title: "إضافة مهمة جديدة",
                      contentBuilder: (setStateDialog) {
                        return [
                          Center(
                            child: SingleChildScrollView(
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 8),
                                    Text(
                                      "يرجى إدخال اسم المهمة ووصفها وتاريخ الانتهاء.",
                                      style:
                                      TextStyle(color: Colors.grey[600]),
                                    ),
                                    const SizedBox(height: 16),
                                    buildTextFormField(
                                      prefixIcon: Icons.task_outlined,
                                      controller: taskNameController,
                                      label: ConstStrings.TaskName,
                                      keyboardType: TextInputType.text,
                                    ),
                                    const SizedBox(height: 12),
                                    buildTextFormField(
                                      prefixIcon: Icons.description,
                                      controller: taskDescriptionController,
                                      label: ConstStrings.TaskDescription,
                                      keyboardType: TextInputType.text,
                                    ),
                                    const SizedBox(height: 12),
                                    GestureDetector(
                                      onTap: () async {
                                        final pickedDate =
                                        await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(2100),
                                        );
                                        if (pickedDate != null) {
                                          final pickedTime =
                                          await showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay.now(),
                                          );
                                          if (pickedTime != null) {
                                            final fullDate = DateTime(
                                              pickedDate.year,
                                              pickedDate.month,
                                              pickedDate.day,
                                              pickedTime.hour,
                                              pickedTime.minute,
                                            );
                                            final formatted =
                                            DateFormat('yyyy-MM-dd – HH:mm')
                                                .format(fullDate);
                                            deadlineController.text = formatted;
                                          }
                                        }
                                      },
                                      child: AbsorbPointer(
                                        child: buildTextFormField(
                                          prefixIcon: Icons.access_time,
                                          controller: deadlineController,
                                          label: "تاريخ ووقت الانتهاء",
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ];
                      },
                      primaryButtonText: "حفظ",
                      primaryButtonIcon: Icons.save,
                      primaryButtonAction: () {
                        if (_formKey.currentState!.validate() &&
                            deadlineController.text.isNotEmpty) {
                          setState(() {
                            stores.insert(0, {
                              "name": taskNameController.text,
                              "gender": taskDescriptionController.text,
                              "deadline": deadlineController.text,
                              "isAssigned": "false",
                              "assignedVolunteers": "",
                            });
                          });
                          Navigator.of(context).pop();
                        }
                      },
                      secondaryButtonText: "تجاهل",
                      secondaryButtonIcon: Icons.cancel,
                      secondaryButtonAction: () {
                        Navigator.of(context).pop();
                      },
                    );
                  },
                  text: ConstStrings.AddTask,
                  icon: Icons.add,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPendingTasksTab(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 1000,
          height: screenHeight * 0.76,
          child: Column(
            children: [
              buildCustomTableHeader([
                CustomTableCell(
                  text: ConstStrings.TaskName,
                  textColor: ConstColors.darkBlue,
                ),
                Container(
                  width: 300,
                  padding: const EdgeInsets.all(12),
                  alignment: Alignment.centerRight,
                  child: Text(
                    ConstStrings.TaskDescription,
                    style: TextStyle(
                        fontSize: 14, color: ConstColors.darkBlue),
                  ),
                ),
                CustomTableCell(
                  text: "تاريخ الانتهاء",
                  textColor: ConstColors.darkBlue,
                ),
                CustomTableCell(
                  text: "",
                  isIcon: true,
                ),
              ]),
              const SizedBox(height: 4),
              SizedBox(
                height: screenHeight * 0.7,
                child: ListView.builder(
                  itemCount: stores.length,
                  itemBuilder: (context, index) {
                    final store = stores[index];

                    return buildCustomTableRow(
                      cells: [
                        CustomTableCell(text: store['name'] ?? ""),
                        Container(
                          width: 300,
                          padding: const EdgeInsets.all(12),
                          alignment: Alignment.centerRight,
                          child: Text(
                            store['gender'] ?? "",
                            style: const TextStyle(
                                fontSize: 14, color: Colors.black),
                          ),
                        ),
                        CustomTableCell(text: store['deadline'] ?? "-"),
                        Container(
                          width: 200,
                          padding: const EdgeInsets.all(12),
                          alignment: Alignment.center,
                          child: (store['isAssigned'] == "true")
                              ? TextButton(
                            onPressed: () {
                              Navigat_To(context,
                                  VolunteerAdminTaskDetailsScreen());
                            },
                            child: Text(
                              ConstStrings.ViewDetails,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: ConstColors.orange,
                                  fontWeight: FontWeight.normal),
                            ),
                          )
                              : TextButton(
                            onPressed: () {
                              _showAssignDialog(context, index);
                            },
                            child: const Text(
                              "إسناد المهمة",
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.blue,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                        CustomTableCell(
                          child: Tooltip(
                            message: ConstStrings.DeleteTask,
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  stores.removeAt(index);
                                });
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
    );
  }

  void _showAssignDialog(BuildContext context, int taskIndex) {
    final volunteersController = TextEditingController();
    List<String> selectedVolunteers = [];

    showCustomDialog(
      context: context,
      title: "إسناد المهمة",
      contentBuilder: (setStateDialog) {
        return [
          GestureDetector(
            onTap: () {
              showVolunteerSelectionDialog(
                context: context,
                allVolunteers: ["ليلى", "محمد", "سارة", "خالد", "أحمد"],
                onSelected: (selected) {
                  setStateDialog(() {
                    selectedVolunteers = selected;
                    volunteersController.text = selected.join(", ");
                  });
                },
              );
            },
            child: AbsorbPointer(
              child: buildTextFormField(
                prefixIcon: Icons.people,
                controller: volunteersController,
                label: "اختر المتطوعين",
              ),
            ),
          ),
          const SizedBox(height: 30),
        ];
      },
      primaryButtonText: "إسناد",
      primaryButtonIcon: Icons.check,
      primaryButtonAction: () {
        if (volunteersController.text.isNotEmpty) {
          setState(() {
            stores[taskIndex]['isAssigned'] = "true";
            stores[taskIndex]['assignedVolunteers'] =
                volunteersController.text;
          });
          Navigator.of(context).pop();
        }
      },
      secondaryButtonText: "إلغاء",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () {
        Navigator.of(context).pop();
      },
    );
  }
}
