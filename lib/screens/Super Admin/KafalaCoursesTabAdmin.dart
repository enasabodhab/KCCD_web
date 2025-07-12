import 'package:flutter/material.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class KafalaCoursesTab extends StatefulWidget {
  const KafalaCoursesTab({super.key});

  @override
  State<KafalaCoursesTab> createState() => _KafalaCoursesTabState();
}

class _KafalaCoursesTabState extends State<KafalaCoursesTab> with TickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> classesData = [
    {"name": "الأول", "weeklySessions": 10},
    {"name": "الثاني", "weeklySessions": 9},
    {"name": "الثالث", "weeklySessions": 11},
    {"name": "الرابع", "weeklySessions": 8},
    // يمكنك إضافة المزيد من الصفوف هنا...
  ];

  List<Map<String, dynamic>> subjects = [
    {
      "name": "رياضيات",
      "weeklySessions": 4,
      "classes": ["الأول", "الثاني", "الثالث"],
    },
    {
      "name": "لغة عربية",
      "weeklySessions": 3,
      "classes": ["الرابع", "الخامس"],
    },
    {
      "name": "علوم",
      "weeklySessions": 2,
      "classes": ["السادس", "السابع", "الثامن"],
    },
  ];

  final List<String> tabTitles = [
    "برنامج الدوام",
    "الصفوف",
    "المواد",
    "المدربين",
    "الفترات الزمنية",

  ];

  final List<String> days = [
    'الأحد',
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    // 'الجمعة', ← نحذف هذه السطر
  ];

  final List<String> selectedWorkTimes = [];
  final List<String> availableTimeRanges = [
    "8:00 - 9:00",
    "9:00 - 10:00",
    "10:00 - 11:00",
    "11:00 - 12:00",
    "12:00 - 1:00",
  ];


  final Map<String, List<String>> timetableData = {
    '8:00': [
      'رياضيات أ. أحمد ',
      'عربية أ. فاطمة ',
      'عربية أ. سامي ',
      'رياضيات أ. أحمد ',
      'رياضيات أ. أحمد ',

    ],
    '9:00': [
      'عربية أ. فاطمة ',
      'فرنسية أ. سامي ',
      'فرنسية أ. أحمد ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',

    ],
    '10:00': [
      'علوم أ. سعاد ',
      'رياضيات أ. أحمد ',
      'رياضيات أ. أحمد ',
      'فرنسية أ. سامي ',
      'رياضيات أ. أحمد ',

    ],
    '11:00': [
      'رياضيات أ. أحمد ',
      'عربية أ. فاطمة ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',

    ],
    '12:00': [
      'رياضيات أ. أحمد ',
      'عربية أ. فاطمة ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',

    ],
    '01:00': [
      'رياضيات أ. أحمد ',
      'عربية أ. فاطمة ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',
      'علوم أ. سعاد ',

    ],
  };

  List<Map<String, dynamic>> trainers = [
    {
      "name": "أ. خالد",
      "subjects": ["رياضيات", "فيزياء"],
      "maxSessionsPerDay": 3,
      "days": ["الأحد", "الثلاثاء"],
    },
    {
      "name": "أ. سارة",
      "subjects": ["لغة عربية", "تاريخ"],
      "maxSessionsPerDay": 2,
      "days": ["الأحد", "الثلاثاء"],
    },
    // أضف باقي المدربين هنا مع الحقول الجديدة
  ];
  final List<String> allSubjects = ["رياضيات", "فيزياء", "لغة عربية", "تاريخ", "علوم"];
  final List<String> allClasses = [
    "الأول", "الثاني", "الثالث", "الرابع", "الخامس",
    "السادس", "السابع", "الثامن", "التاسع",
    "العاشر", "الحادي عشر", "الثاني عشر", "الثالث ثانوي"
  ];
  @override
  void initState() {
    _tabController = TabController(length: tabTitles.length, vsync: this);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: ConstColors.darkBlue,
          title: const Text("دورات الكفالة"),
          centerTitle: false,
          automaticallyImplyLeading: false,

        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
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
              const SizedBox(height: 16),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTimetableTab(),
                    _buildClassesTab(),
                    _buildSubjectsTab(),
                    _buildTrainersTab(),
                    _buildFixedTimeSlotsTable()                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildTimetableTab() {
    String? selectedClass;
    String? selectedSubject;

    return StatefulBuilder(
      builder: (context, setStateTab) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ الفلاتر بنفس عرض الجدول
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  child: Row(
                    children: [
                      // اختيار الصف
                      SizedBox(
                        width: 355,
                        child: DropdownButtonFormField<String>(
                          value: selectedClass,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: "الصف",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          ),
                          items: [null, ...allClasses].map((className) {
                            return DropdownMenuItem<String>(
                              value: className,
                              child: Text(className ?? "الكل"),
                            );
                          }).toList(),
                          onChanged: (value) => setStateTab(() => selectedClass = value),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // اختيار المادة
                      SizedBox(
                        width: 355,
                        child: DropdownButtonFormField<String>(
                          value: selectedSubject,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: "المادة",
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          ),
                          items: [null, ...allSubjects].map((subject) {
                            return DropdownMenuItem<String>(
                              value: subject,
                              child: Text(subject ?? "الكل"),
                            );
                          }).toList(),
                          onChanged: (value) => setStateTab(() => selectedSubject = value),
                        ),
                      ),
                      const SizedBox(width: 26),

                      // زر التوليد
                      ElevatedButton(
                        onPressed: () {
                          // منطق التوليد
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("جاري توليد الجدول...")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ConstColors.darkBlue,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        ),
                        child: const Text("توليد البرنامج", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ✅ الجدول
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Table(
                      border: TableBorder.all(color: Colors.grey.shade300),
                      columnWidths: {
                        0: const FixedColumnWidth(100),
                        for (int i = 1; i <= days.length; i++) i: const FixedColumnWidth(160),
                      },
                      children: [
                        TableRow(
                          decoration: BoxDecoration(color: ConstColors.darkBlue),
                          children: [
                            _buildTableHeaderCell('الوقت'),
                            ...days.map((day) => _buildTableHeaderCell(day)).toList(),
                          ],
                        ),
                        ...timetableData.entries.map(
                              (entry) => _buildTimeSlot(entry.key, entry.value),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  Widget _buildTableHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
  TableRow _buildTimeSlot(String time, List<String> subjects) {
    return TableRow(
      decoration: BoxDecoration(color: Colors.grey[50]),
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Center(
            child: Text(
              time,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: ConstColors.darkBlue,
              ),
            ),
          ),
        ),
        ...subjects.map(
              (subject) {
            final cleaned = subject.replaceAll(RegExp(r'\s\d+$'), '');
            final subjectMatch = RegExp(r'^(.*?)\s+أ\.\s*(.+)$').firstMatch(cleaned);
            final subjectName = subjectMatch?.group(1)?.trim() ?? '';
            final teacherName = subjectMatch != null ? 'أ. ${subjectMatch.group(2)?.trim()}' : '';
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    subjectName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    teacherName,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
  Widget _buildTrainersTab() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tableMaxWidth = constraints.maxWidth < 900 ? constraints.maxWidth : 900.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: tableMaxWidth),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildCustomTableHeader(
                          [
                            CustomTableCell(text: "الاسم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "المواد", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: " الحصص/اليوم", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "الأيام المتاحة", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "", isIcon: true),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Column(
                          children: trainers.map((trainer) {
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: trainer["name"]),
                                CustomTableCell(text: (trainer["subjects"] as List<String>).join(", ")),
                                CustomTableCell(text: trainer["maxSessionsPerDay"].toString()),
                                CustomTableCell(text: (trainer["days"] as List<String>).join(", ")),
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'حذف المدرب',
                                    child: IconButton(
                                      icon: const Icon(Icons.person_remove, color: Colors.red),
                                      onPressed: () {
                                        setState(() {
                                          trainers.remove(trainer);
                                        });
                                      },
                                    ),
                                  ),
                                  isIcon: true,
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _showAddTrainerDialog(),
                icon: const Icon(Icons.add, color: ConstColors.orange),
                label: const Text(
                  "إضافة مدرب جديد",
                  style: TextStyle(color: ConstColors.orange),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  void _showAddTrainerDialog() {
    final nameController = TextEditingController();
    final List<String> selectedSubjects = [];
    final List<String> selectedDays = [];
    int? selectedMaxSessions;
    final _formKey = GlobalKey<FormState>();

    showCustomDialog(
      context: context,
      title: "إضافة مدرب جديد",
      contentBuilder: (setStateDialog) {
        return [
          SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text("يرجى إدخال المعلومات الخاصة بالمدرب .", style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 30),

                  /// الاسم
                  buildTextFormField(
                    controller: nameController,
                    label: "الاسم الكامل",
                    keyboardType: TextInputType.name,
                  ),

                  const SizedBox(height: 20),

                  /// عدد الحصص في اليوم
                  Text("عدد الحصص في اليوم", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int>(
                    value: selectedMaxSessions,
                    items: List.generate(5, (index) => index + 1)
                        .map((number) => DropdownMenuItem<int>(
                      value: number,
                      child: Text(number.toString()),
                    ))
                        .toList(),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    onChanged: (value) {
                      setStateDialog(() {
                        selectedMaxSessions = value!;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'يرجى اختيار عدد الحصص' : null,
                  ),

                  const SizedBox(height: 20),
                  Text("اختر المواد", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  ElevatedButton.icon(
                    onPressed: () {
                      showSimpleMultiSelectDialog(
                        context: context,
                        title: "اختر المواد التي يقوم بتدريسها",
                        allItems: allSubjects,
                        initiallySelected: selectedSubjects,
                        onSelected: (values) {
                          setStateDialog(() {
                            selectedSubjects.clear();
                            selectedSubjects.addAll(values);
                          });
                        },
                      );
                    },
                    icon: const Icon(Icons.list),
                    label: Text(
                      selectedSubjects.isEmpty
                          ? "اضغط لاختيار المواد"
                          : "تم اختيار ${selectedSubjects.length} مادة",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.darkBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Text("اختر الأيام", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  ElevatedButton.icon(
                    onPressed: () {
                      showSimpleMultiSelectDialog(
                        context: context,
                        title: "اختر الأيام المتاحة",
                        allItems: days,
                        initiallySelected: selectedDays,
                        onSelected: (values) {
                          setStateDialog(() {
                            selectedDays.clear();
                            selectedDays.addAll(values);
                          });
                        },
                      );
                    },
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      selectedDays.isEmpty
                          ? "اضغط لاختيار الأيام"
                          : "تم اختيار ${selectedDays.length} يوم",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.darkBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ];
      },
      primaryButtonText: "إضافة",
      primaryButtonIcon: Icons.save,
      primaryButtonAction: () {
        if (_formKey.currentState!.validate()) {
          final name = nameController.text.trim();

          if (name.isEmpty || selectedSubjects.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("يرجى إدخال الاسم واختيار مادة واحدة على الأقل")),
            );
            return;
          }

          if (selectedMaxSessions == null || selectedDays.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("يرجى اختيار عدد الحصص والأيام")),
            );
            return;
          }

          if (mounted) {
            setState(() {
              trainers.add({
                "name": name,
                "subjects": List.from(selectedSubjects),
                "days": List.from(selectedDays),
                "maxSessionsPerDay": selectedMaxSessions,
              });
            });
            Navigator.of(context).pop();
          }
        }
      },
      secondaryButtonText: "تجاهل",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () => Navigator.of(context).pop(),
    );
  }
  void showSimpleMultiSelectDialog({
    required BuildContext context,
    required String title,
    required List<String> allItems,
    required List<String> initiallySelected,
    required Function(List<String>) onSelected,
  }) {
    List<String> selectedItems = List.from(initiallySelected);

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: ConstColors.gray,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.35,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: ConstColors.darkBlue)),
                  const Divider(height: 24, thickness: 1),
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      children: allItems.map((item) {
                        return CheckboxListTile(
                          value: selectedItems.contains(item),
                          onChanged: (val) {
                            if (val == true) {
                              selectedItems.add(item);
                            } else {
                              selectedItems.remove(item);
                            }
                            (context as Element).markNeedsBuild();
                          },
                          title: Text(item),
                          controlAffinity: ListTileControlAffinity.leading,
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.cancel),
                        label: const Text("إلغاء"),
                        style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          onSelected(selectedItems);
                        },
                        icon: const Icon(Icons.done),
                        label: const Text("تم"),
                        style: ElevatedButton.styleFrom(backgroundColor: ConstColors.orange),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  Widget _buildSubjectsTab() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tableMaxWidth = constraints.maxWidth < 900 ? constraints.maxWidth : 900.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: tableMaxWidth),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildCustomTableHeader(
                          [
                            CustomTableCell(text: "اسم المادة", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "عدد الحصص/أسبوع", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "الصفوف", textColor: ConstColors.darkBlue),
                            CustomTableCell(text: "", isIcon: true),
                          ],
                        ),
                        const SizedBox(height: 7),
                        Column(
                          children: subjects.map((subject) {
                            return buildCustomTableRow(
                              cells: [
                                CustomTableCell(text: subject["name"]),
                                CustomTableCell(text: subject["weeklySessions"].toString()),
                                CustomTableCell(
                                  text: List<String>.from(subject["classes"]).join(", "),
                                ),
                                CustomTableCell(
                                  child: Tooltip(
                                    message: 'حذف المادة',
                                    child: IconButton(
                                      icon: const Icon(Icons.delete_forever, color: Colors.red),
                                      onPressed: () {
                                        setState(() {
                                          subjects.remove(subject);
                                        });
                                      },
                                    ),
                                  ),
                                  isIcon: true,
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => _showAddSubjectDialog(),
                icon: const Icon(Icons.add, color: ConstColors.orange),
                label: const Text(
                  "إضافة مادة جديدة",
                  style: TextStyle(color: ConstColors.orange),
                ),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  void _showAddSubjectDialog() {
    final nameController = TextEditingController();
    final classesSelected = <String>[];
    int? selectedSessions; // ✅ بديل sessionCountController
    final _formKey = GlobalKey<FormState>();

    showCustomDialog(
      context: context,
      title: "إضافة مادة جديدة",
      contentBuilder: (setStateDialog) {
        return [
          SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildTextFormField(
                    controller: nameController,
                    label: "اسم المادة",
                    keyboardType: TextInputType.name,
                  ),
                  const SizedBox(height: 20),

                  /// Dropdown بدل TextField
                  Text("عدد الحصص في الأسبوع", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int>(
                    value: selectedSessions,
                    items: List.generate(10, (index) => index + 1)
                        .map((num) => DropdownMenuItem<int>(
                      value: num,
                      child: Text(num.toString()),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setStateDialog(() {
                        selectedSessions = value;
                      });
                    },
                    validator: (value) =>
                    value == null ? 'يرجى اختيار عدد الحصص' : null,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Text("اختر الصفوف", style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  ElevatedButton.icon(
                    onPressed: () {
                      showSimpleMultiSelectDialog(
                        context: context,
                        title: "اختر الصفوف",
                        allItems: allClasses,
                        initiallySelected: classesSelected,
                        onSelected: (values) {
                          setStateDialog(() {
                            classesSelected.clear();
                            classesSelected.addAll(values.cast<String>());
                          });
                        },
                      );
                    },
                    icon: const Icon(Icons.class_),
                    label: Text(
                      classesSelected.isEmpty
                          ? "اضغط لاختيار الصفوف"
                          : "تم اختيار ${classesSelected.length} صف",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ConstColors.darkBlue,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ];
      },
      primaryButtonText: "إضافة",
      primaryButtonIcon: Icons.save,
      primaryButtonAction: () {
        if (_formKey.currentState!.validate()) {
          final name = nameController.text.trim();

          if (name.isEmpty || classesSelected.isEmpty || selectedSessions == null) return;

          setState(() {
            subjects.add({
              "name": name,
              "weeklySessions": selectedSessions,
              "classes": List<String>.from(classesSelected),
            });
          });

          Navigator.of(context).pop();
        }
      },
      secondaryButtonText: "تجاهل",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () => Navigator.of(context).pop(),
    );
  }
  Widget _buildClassesTab() {
    final allPossibleClasses = [
      "الصف الأول",
      "الصف الثاني",
      "الصف الثالث",
      "الصف الأول الثانوي",
      "الصف الثاني الثانوي",
      "الصف الثالث الثانوي"
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final tableMaxWidth = constraints.maxWidth < 500 ? constraints.maxWidth : 500.0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ جدول الصفوف
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(minWidth: tableMaxWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildCustomTableHeader([
                      CustomTableCell(text: "اسم الصف", textColor: ConstColors.darkBlue),
                      CustomTableCell(text: "عدد الحصص/أسبوع", textColor: ConstColors.darkBlue),
                    ]),
                    const SizedBox(height: 7),
                    ...classesData.map((entry) {
                      return buildCustomTableRow(
                        cells: [
                          CustomTableCell(text: entry['name']),
                          CustomTableCell(text: entry['weeklySessions'].toString()),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ✅ زر الإضافة بمحاذاة اليسار أسفل الجدول
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: TextButton.icon(
                  onPressed: () => _showAddClassDialog(context),
                  icon: const Icon(Icons.add, color: ConstColors.orange),
                  label: const Text(
                    "إضافة صف جديد",
                    style: TextStyle(color: ConstColors.orange),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
  void _showAddClassDialog(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    final allPossibleClasses = [
      "الصف الأول",
      "الصف الثاني",
      "الصف الثالث",
      "الصف الأول الثانوي",
      "الصف الثاني الثانوي",
      "الصف الثالث الثانوي"
    ];

    final addedClasses = classesData.map((c) => c['name'] as String).toList();
    final availableClasses = allPossibleClasses.where((c) => !addedClasses.contains(c)).toList();

    String? selectedClassName;
    int? weeklySessions;

    if (availableClasses.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تمت إضافة جميع الصفوف")),
      );
      return;
    }

    showCustomDialog(
      context: context,
      title: "إضافة صف جديد",
      contentBuilder: (setStateDialog) {
        return [
          Form(
            key: _formKey,
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: selectedClassName,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: "اسم الصف",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  items: availableClasses.map((className) {
                    return DropdownMenuItem(
                      value: className,
                      child: Text(className),
                    );
                  }).toList(),
                  onChanged: (value) => setStateDialog(() => selectedClassName = value),
                  validator: (val) => val == null ? 'يرجى اختيار اسم الصف' : null,
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<int>(
                  value: weeklySessions,
                  isExpanded: true,
                  items: List.generate(20, (index) => index + 1)
                      .map((num) => DropdownMenuItem<int>(
                    value: num,
                    child: Text(num.toString()),
                  ))
                      .toList(),
                  onChanged: (value) => setStateDialog(() => weeklySessions = value),
                  decoration: InputDecoration(
                    labelText: "عدد الحصص الأسبوعية",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  ),
                  validator: (val) => val == null ? 'يرجى اختيار عدد الحصص' : null,
                ),
              ],
            ),
          ),
        ];
      },
      primaryButtonText: "إضافة",
      primaryButtonIcon: Icons.save,
      primaryButtonAction: () {
        if (_formKey.currentState!.validate()) {
          if (selectedClassName == null || weeklySessions == null) return;

          // إضافة الصف
          classesData.add({
            "name": selectedClassName,
            "weeklySessions": weeklySessions,
          });

          Navigator.pop(context);
        }
      },
      secondaryButtonText: "إلغاء",
      secondaryButtonIcon: Icons.cancel,
      secondaryButtonAction: () => Navigator.pop(context),
    );
  }
  Widget _buildInfoTile(String title, List<String> items) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ConstColors.darkBlue,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: items.map((item) => Chip(label: Text(item))).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildFixedTimeSlotsTable() {
    final List<String> days = ["الأحد", "الاثنين", "الثلاثاء", "الأربعاء", "الخميس"];
    final List<String> periods = [
      "الحصة 1",
      "الحصة 2",
      "الحصة 3",
      "الحصة 4",
      "الحصة 5",
      "الحصة 6",
      "الحصة 7",
    ];

    // توليد توقيت الحصص: تبدأ من 08:00 صباحًا وتستمر كل حصة ساعة
    final List<String> timeSlots = List.generate(periods.length, (index) {
      final startHour = 8 + index;
      final endHour = startHour + 1;
      final start = TimeOfDay(hour: startHour, minute: 0).format(context);
      final end = TimeOfDay(hour: endHour, minute: 0).format(context);
      return "$start - $end";
    });

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Table(
            border: TableBorder.all(color: Colors.grey.shade300),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: {
              0: const FixedColumnWidth(100),
              for (int i = 1; i <= periods.length; i++) i: const FixedColumnWidth(120),
            },
            children: [
              // Header row
              TableRow(
                decoration: BoxDecoration(color: ConstColors.darkBlue),
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("اليوم", style: TextStyle(color: Colors.white), textAlign: TextAlign.center),
                  ),
                  ...List.generate(periods.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(periods[index], style: const TextStyle(color: Colors.white), textAlign: TextAlign.center),
                    );
                  }),
                ],
              ),
              // Data rows for each day
              ...days.map((day) {
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(day, textAlign: TextAlign.center),
                    ),
                    ...timeSlots.map((time) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(time, textAlign: TextAlign.center),
                      );
                    }).toList(),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

}
