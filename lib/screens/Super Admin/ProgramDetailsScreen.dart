import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart' as picker;
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/component/dialog_component.dart';
import '../../component/button_component.dart';
import '../../constant/colors.dart';
import 'SuperAdminViewAllprograms.dart';

class ProgramDetailsScreen extends StatefulWidget {
  final Program program;

  const ProgramDetailsScreen({super.key, required this.program});

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  String adminName = "أ. أحمد محمد";
  int numParticipants = 120;
  int? numVolunteers;
  List<WorkTime> workTimes = [];
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  Future<void> _showEditVolunteersDialog() async {
    final c = TextEditingController(text: numVolunteers?.toString() ?? '');
    await showDialog(
      context: context,
      builder: (ctx) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380), // تحديد أقصى عرض
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: ConstColors.gray,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: const EdgeInsets.all(16), // تقليل الهوامش الداخلية
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'تعيين المتطوعين',
                      style: TextStyle(
                        fontSize: 18, // تصغير حجم النص
                        fontWeight: FontWeight.bold,
                        color: ConstColors.darkBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 1,
                      color: ConstColors.darkBlue,
                    ),
                    const SizedBox(height: 16),

                    // حقل الإدخال
                    TextFormField(
                      controller: c,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'أدخل عدد المتطوعين',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                        filled: true,
                        fillColor: ConstColors.white,
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 20),

                    // الأزرار
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        customButton(
                          textColor: Colors.white,
                          iconColor: Colors.white,
                          text: "إلغاء",
                          color: ConstColors.orange,
                          onPressed: () => Navigator.pop(ctx),
                          icon: Icons.close,
                        ),
                        const SizedBox(width: 10), // تقليل المسافة بين الأزرار
                        customButton(
                          textColor: Colors.white,
                          iconColor: Colors.white,
                          text: "حفظ",
                          color: ConstColors.orange,
                          onPressed: () {
                            if (c.text.isNotEmpty && int.tryParse(c.text) != null) {
                              setState(() => numVolunteers = int.parse(c.text));
                              Navigator.pop(ctx);
                            }
                          },
                          icon: Icons.check,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Future<void> _showAddTimeDialog() async {
    int selectedDay = 1;
    int selectedPeriod = 1;
    TextEditingController startTimeController = TextEditingController();
    TextEditingController endTimeController = TextEditingController();
    final timeFormat = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$'); // صيغة HH:mm 24 ساعة

    await showDialog(
      context: context,
      builder: (ctx) {
        final screenWidth = MediaQuery.of(ctx).size.width;

        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: screenWidth < 500 ? screenWidth * 0.9 : 400),
            child: Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              backgroundColor: ConstColors.gray,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: StatefulBuilder(
                    builder: (context, setStateDialog) => SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'إضافة وقت متاح',
                            style: GoogleFonts.tajawal(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: ConstColors.darkBlue,
                            ),
                          ),
                          const SizedBox(height: 12),

                          DropdownButtonFormField<int>(
                            value: selectedDay,
                            items: List.generate(7, (index) {
                              final days = ['الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
                              return DropdownMenuItem(value: index + 1, child: Text(days[index]));
                            }),
                            onChanged: (val) => setStateDialog(() => selectedDay = val ?? 1),
                            decoration: const InputDecoration(labelText: 'اختر اليوم'),
                          ),

                          const SizedBox(height: 12),

                          DropdownButtonFormField<int>(
                            value: selectedPeriod,
                            items: const [
                              DropdownMenuItem(value: 1, child: Text("صباحًا")),
                              DropdownMenuItem(value: 2, child: Text("مساءً")),
                            ],
                            onChanged: (val) => setStateDialog(() => selectedPeriod = val ?? 1),
                            decoration: const InputDecoration(labelText: 'اختر الفترة'),
                          ),

                          const SizedBox(height: 12),

                          // حقل إدخال وقت البداية
                          TextFormField(
                            controller: startTimeController,
                            decoration: InputDecoration(
                              labelText: 'وقت البداية (HH:mm)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              filled: true,
                              fillColor: ConstColors.white,
                            ),
                            keyboardType: TextInputType.datetime,
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 12),

                          // حقل إدخال وقت النهاية
                          TextFormField(
                            controller: endTimeController,
                            decoration: InputDecoration(
                              labelText: 'وقت النهاية (HH:mm)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              filled: true,
                              fillColor: ConstColors.white,
                            ),
                            keyboardType: TextInputType.datetime,
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 20),

                          LayoutBuilder(
                            builder: (context, constraints) {
                              final isNarrow = constraints.maxWidth < 300;
                              return isNarrow
                                  ? Column(
                                children: [
                                  customButton(
                                    text: 'إلغاء',
                                    icon: Icons.close,
                                    color: ConstColors.orange,
                                    textColor: Colors.white,
                                    iconColor: Colors.white,
                                    onPressed: () => Navigator.pop(ctx),
                                  ),
                                  const SizedBox(height: 10),
                                  customButton(
                                    text: 'حفظ',
                                    icon: Icons.check,
                                    color: ConstColors.orange,
                                    textColor: Colors.white,
                                    iconColor: Colors.white,
                                    onPressed: () {
                                      if (timeFormat.hasMatch(startTimeController.text) && timeFormat.hasMatch(endTimeController.text)) {
                                        final period = TimePeriod(
                                          timePeriodID: selectedPeriod,
                                          startTime: startTimeController.text,
                                          endTime: endTimeController.text,
                                        );
                                        final existing = workTimes.firstWhere(
                                              (w) => w.weekDayID == selectedDay,
                                          orElse: () => WorkTime(weekDayID: selectedDay, periods: []),
                                        );
                                        setState(() {
                                          if (!workTimes.contains(existing)) {
                                            existing.periods.add(period);
                                            workTimes.add(existing);
                                          } else {
                                            existing.periods.add(period);
                                          }
                                        });
                                        Navigator.pop(ctx);
                                      } else {
                                        // عرض رسالة خطأ أو تنبيه
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('الرجاء إدخال وقت صحيح بالصيغة HH:mm')),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              )
                                  : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  customButton(
                                    text: 'إلغاء',
                                    icon: Icons.close,
                                    color: ConstColors.orange,
                                    textColor: Colors.white,
                                    iconColor: Colors.white,
                                    onPressed: () => Navigator.pop(ctx),
                                  ),
                                  const SizedBox(width: 10),
                                  customButton(
                                    text: 'حفظ',
                                    icon: Icons.check,
                                    color: ConstColors.orange,
                                    textColor: Colors.white,
                                    iconColor: Colors.white,
                                    onPressed: () {
                                      if (timeFormat.hasMatch(startTimeController.text) && timeFormat.hasMatch(endTimeController.text)) {
                                        final period = TimePeriod(
                                          timePeriodID: selectedPeriod,
                                          startTime: startTimeController.text,
                                          endTime: endTimeController.text,
                                        );
                                        final existing = workTimes.firstWhere(
                                              (w) => w.weekDayID == selectedDay,
                                          orElse: () => WorkTime(weekDayID: selectedDay, periods: []),
                                        );
                                        setState(() {
                                          if (!workTimes.contains(existing)) {
                                            existing.periods.add(period);
                                            workTimes.add(existing);
                                          } else {
                                            existing.periods.add(period);
                                          }
                                        });
                                        Navigator.pop(ctx);
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('الرجاء إدخال وقت صحيح بالصيغة HH:mm')),
                                        );
                                      }
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTimePickerButton({required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          backgroundColor: ConstColors.darkBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(label, style: GoogleFonts.tajawal(fontSize: 14, fontWeight: FontWeight.w500)),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          backgroundColor: ConstColors.darkBlue,
          title: Text(
            widget.program.title,
            style: GoogleFonts.tajawal(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // العنوان الرئيسي
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text(
                  "تفاصيل البرنامج",
                  style: GoogleFonts.tajawal(
                    color: ConstColors.darkBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Divider(
                color: ConstColors.darkBlue.withOpacity(0.3),
                thickness: 1,
                endIndent: 8,
                height: 20,
              ),
              const SizedBox(height: 20),

              // بطاقة المعلومات
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                child: Column(
                  children: [
                    _buildInfoItem(
                      icon: Icons.flag,
                      label: "اسم البرنامج",
                      value: widget.program.title,
                    ),
                    const SizedBox(height: 20),
                    _buildInfoItem(
                      icon: Icons.admin_panel_settings,
                      label: "اسم الأدمن",
                      value: adminName,
                    ),
                    const SizedBox(height: 20),
                    _buildInfoItem(
                      icon: Icons.groups,
                      label: "عدد المنتسبين",
                      value: numParticipants.toString(),
                    ),
                    const SizedBox(height: 20),
                    _buildVolunteersSection(),
                    const SizedBox(height: 20),
                    _buildWorkTimesSection (),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: ConstColors.darkBlue, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.tajawal(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: GoogleFonts.tajawal(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVolunteersSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Icon(Icons.volunteer_activism, color: ConstColors.darkBlue, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "عدد المتطوعين",
                        style: GoogleFonts.tajawal(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        numVolunteers == null ? "لم يتم التعيين" : numVolunteers.toString(),
                        style: GoogleFonts.tajawal(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: numVolunteers == null ? Colors.grey : ConstColors.darkBlue,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 100,
          child: ElevatedButton(
            onPressed: _showEditVolunteersDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: ConstColors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.edit, size: 18),
                const SizedBox(width: 6),
                Text(
                  'تعديل',
                  style: GoogleFonts.tajawal(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildWorkTimesSection() {
    final periodNames = {1: 'صباحًا', 2: 'مساءً'};
    final days = ['الأحد','الإثنين','الثلاثاء','الأربعاء','الخميس','الجمعة','السبت'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.access_time, color: ConstColors.darkBlue, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("الأوقات المتاحة", style: GoogleFonts.tajawal(fontSize: 14, color: Colors.grey.shade700)),
                      const SizedBox(height: 4),
                      if (workTimes.isEmpty)
                        Text("لم يتم التعيين", style: GoogleFonts.tajawal(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey))
                      else
                        ...workTimes.expand((w) => w.periods.map((p) => Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            "${days[w.weekDayID - 1]} - ${periodNames[p.timePeriodID]}: ${p.startTime} - ${p.endTime}",
                            style: GoogleFonts.tajawal(fontSize: 16, fontWeight: FontWeight.bold, color: ConstColors.darkBlue),
                          ),
                        ))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 100,
          child: ElevatedButton(
            onPressed: _showAddTimeDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: ConstColors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.edit_calendar, size: 18),
                const SizedBox(width: 6),
                Text(
                  workTimes.isEmpty ? 'تعديل' : 'إضافة',
                  style: GoogleFonts.tajawal(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

}
class TimePeriod {
  final int timePeriodID;
  final String startTime;
  final String endTime;

  TimePeriod({required this.timePeriodID, required this.startTime, required this.endTime});
}

class WorkTime {
  final int weekDayID;
  final List<TimePeriod> periods;

  WorkTime({required this.weekDayID, required this.periods});
}