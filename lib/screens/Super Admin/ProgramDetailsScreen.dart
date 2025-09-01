import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/GetProgrambyID%20cubit/GetProgrambyID_state.dart';
import 'package:kccd_web/component/dialog_component.dart';
import 'package:kccd_web/models/GetProgrambyID_model.dart';
import '../../bloc/ClearKCCDProgramWorkTimes cubit/ClearKCCDProgramWorkTimes_cubit.dart';
import '../../bloc/ClearKCCDProgramWorkTimes cubit/ClearKCCDProgramWorkTimes_state.dart';
import '../../bloc/GetProgrambyID cubit/GetProgrambyID_cubit.dart';
import '../../bloc/SetKCCDProgramWorkTimes cubit/SetKCCDProgramWorkTimes_cubit.dart';
import '../../bloc/SetKCCDProgramWorkTimes cubit/SetKCCDProgramWorkTimes_state.dart';
import '../../bloc/SetMaxProgramVolunteers cubit/SetMaxProgramVolunteers_cubit.dart';
import '../../bloc/SetMaxProgramVolunteers cubit/SetMaxProgramVolunteers_state.dart';
import '../../bloc/UpdateBudget/UpdateBudgetCubit.dart';
import '../../bloc/UpdateBudget/UpdateBudgetState.dart';
import '../../bloc/UpdateMaxProgramVolunteers cubit/UpdateMaxProgramVolunteers_cubit.dart';
import '../../bloc/UpdateMaxProgramVolunteers cubit/UpdateMaxProgramVolunteers_state.dart';
import '../../component/button_component.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../constant/colors.dart';
import '../../models/SetMaxProgramVolunteers_model.dart';


import '../../models/UpdateBudgetModel.dart';
class ProgramDetailsScreen extends StatefulWidget {
  // final Program program;

  const ProgramDetailsScreen({super.key});

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {


  final _formKey = GlobalKey<FormState>();
  final _budgetFormKey = GlobalKey<FormState>();

  Future<void> _showEditVolunteersDialog(GetProgrambyIDCubit getCubit,GetProgrambyIDModel model) async {
    final maxNumberVoleenter = TextEditingController(text: model.data.MaxVolunteers.toString() ??'' );
    await showDialog(
      context: context,
      builder: (ctx) => MultiBlocProvider(
        providers: [
          BlocProvider(
          create: (context) => SetMaxProgramVolunteersCubit(),),
    BlocProvider(
    create: (context) => UpdateMaxProgramVolunteersCubit(),),
        ],
        child: BlocConsumer<SetMaxProgramVolunteersCubit,SetMaxProgramVolunteersState>(
          listener:(context, state)  {
            if(state is SetMaxProgramVolunteersSuccessState){
              Navigator.of(context).pop(); // إغلاق النافذة
                getCubit.getProgrambyID();
              final model = SetMaxProgramVolunteersCubit.get(context).setMaxVolunteersModel;
              if (model != null) {
                showTopLeftSnackbar(context, model.message);
                print(model.message);
              }



            }else if (state is SetMaxProgramVolunteersErrorState){
              print('error');

              print('error');
              print('error: ${state.error}');
              showTopLeftSnackbar(context,
                  ' ${state.error}', isError: true);


            }

          },
          builder: (context, state) {
            return BlocConsumer<UpdateMaxProgramVolunteersCubit,UpdateMaxProgramVolunteersState>(
              listener:(context, state)  {
                if(state is UpdateMaxProgramVolunteersSuccessState){
                  Navigator.of(context).pop(); // إغلاق النافذة
                  getCubit.getProgrambyID();
                  final model = UpdateMaxProgramVolunteersCubit.get(context).updateMaxProgramVolunteersModel;
                  if (model != null) {
                    showTopLeftSnackbar(context, model.message);
                    print(model.message);
                  }



                }else if (state is UpdateMaxProgramVolunteersErrorState){
                  print('error');

                  print('error');
                  print('error: ${state.error}');
                  showTopLeftSnackbar(context,
                      ' ${state.error}', isError: true);


                }

              },
              builder: (context, state) {
                return Center(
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
                          child: Form(
                            key: _formKey,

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
                                  controller: maxNumberVoleenter,
                                  validator:(val) => val!.isEmpty ? "الرجاء إدخال الحد الأقصى للمتطوعين." : null,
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

                                    ConditionalBuilder(
                                      condition: state is! SetMaxProgramVolunteersLodingState,
                                      builder: (context) =>    customButton(
                                        textColor: Colors.white,
                                        iconColor: Colors.white,
                                        text: "حفظ",
                                        color: ConstColors.orange,
                                        onPressed: () {
                                          if (_formKey.currentState!.validate()) {
                                            // Navigator.of(context).pop(); // إغلاق النافذة

                                            model.data.MaxVolunteers == null
                                                ?  SetMaxProgramVolunteersCubit.get(context).SetMaxVolunteers(
                                                max_volunteers: maxNumberVoleenter.text)
                                                :  UpdateMaxProgramVolunteersCubit.get(context).UpdateMaxVolunteers(
                                                max_volunteers: maxNumberVoleenter.text);

                                            // تنفيذ الحفظ أو الإضافة
                                          }

                                        },
                                        icon: Icons.check,
                                      ),
                                      fallback: (context) => Center(
                                        child: CircularProgressIndicator(
                                          color: ConstColors.orange,
                                        ),
                                      ),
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
              },
            );
          },

        ),
      ),
    );
  }
  Future<void> _showEditBudgetDialog(
      BuildContext context, GetProgrambyIDCubit getCubit, GetProgrambyIDModel model) async {
    final budgetController = TextEditingController(text: model.data.budget?.toString() ?? '');
    final externalBudgetController = TextEditingController(text: model.data.externalBudget?.toString() ?? '');
    final stationeryBudgetController = TextEditingController(text: model.data.stationeryBudget?.toString() ?? '');
    final couponBudgetController = TextEditingController(text: model.data.couponBudget?.toString() ?? '');
    final otherBudgetController = TextEditingController(text: model.data.otherBudget?.toString() ?? '');

    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (ctx) => BlocProvider(
        create: (_) => UpdateBudgetCubit(),
        child: BlocConsumer<UpdateBudgetCubit, UpdateBudgetState>(
          listener: (context, state) {
            if (state is UpdateBudgetSuccessState) {
              final updated = state.updateBudgetModel.budget;

              // تحديث القيم في الموديل الحالي فقط
              model.data.budget = int.tryParse(updated.budget.toString()) ?? 0;
              model.data.externalBudget = updated.externalBudget;
              model.data.stationeryBudget = updated.stationeryBudget;
              model.data.couponBudget = updated.couponBudget;
              model.data.otherBudget = updated.otherBudget;

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.updateBudgetModel.message),
                  backgroundColor: Colors.green,
                ),
              );

              Navigator.pop(ctx);
            } else if (state is UpdateBudgetErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error), backgroundColor: Colors.red),
              );
            }
          },

          builder: (context, state) {
            final updateCubit = UpdateBudgetCubit.get(context);

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Dialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  backgroundColor: ConstColors.gray,
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Form(
                        key: formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'تعيين الميزانية',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Divider(color: ConstColors.darkBlue),

                              _buildBudgetField("الميزانية الكلية", budgetController),
                              const SizedBox(height: 10),
                              _buildBudgetField("ميزانية خارجية", externalBudgetController),
                              const SizedBox(height: 10),
                              _buildBudgetField("ميزانية قرطاسية", stationeryBudgetController),
                              const SizedBox(height: 10),
                              _buildBudgetField("ميزانية كوبونات", couponBudgetController),
                              const SizedBox(height: 10),
                              _buildBudgetField("أخرى", otherBudgetController),

                              const SizedBox(height: 20),
                              if (state is UpdateBudgetLoadingState)
                                const Center(child: CircularProgressIndicator())
                              else
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    customButton(
                                      text: 'إلغاء',
                                      icon: Icons.close,
                                      color: Colors.grey,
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
                                        if (formKey.currentState!.validate()) {
                                          updateCubit.updateBudget(
                                            budgetId: model.data.id!,
                                            budget: int.parse(budgetController.text),
                                            externalBudget: double.parse(externalBudgetController.text),
                                            stationeryBudget: double.parse(stationeryBudgetController.text),
                                            couponBudget: double.parse(couponBudgetController.text),
                                            otherBudget: double.parse(otherBudgetController.text),
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                )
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
        ),
      ),
    );
  }

  Widget _buildBudgetField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      validator: (val) => val!.isEmpty ? "الرجاء إدخال قيمة صحيحة" : null,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        filled: true,
        fillColor: ConstColors.white,
      ),
    );
  }

  // Widget _buildBudgetSection(BuildContext context, GetProgrambyIDModel model, GetProgrambyIDCubit getCubit) {
  //   return BlocBuilder<UpdateBudgetCubit, UpdateBudgetState>(
  //     builder: (context, state) {
  //       return Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Expanded(
  //             child: Container(
  //               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  //               decoration: BoxDecoration(
  //                 color: Colors.grey.shade100,
  //                 borderRadius: BorderRadius.circular(10),
  //                 border: Border.all(color: Colors.grey.shade300),
  //               ),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   Row(
  //                     children: [
  //                       Icon(Icons.monetization_on, color: ConstColors.darkBlue, size: 22),
  //                       const SizedBox(width: 8),
  //                       const Text("الميزانية", style: TextStyle(fontWeight: FontWeight.w600)),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 10),
  //                   Text("الميزانية الداخلية: ${model.data.budget ?? "لم يتم التعيين"}"),
  //                   Text(" التبرعات خارجية: ${model.data.externalBudget ?? "لم يتم التعيين"}"),
  //                   Text("قرطاسية: ${model.data.stationeryBudget ?? "لم يتم التعيين"}"),
  //                   Text("كوبونات: ${model.data.couponBudget ?? "لم يتم التعيين"}"),
  //                   Text(" تبرعات أخرى: ${model.data.otherBudget ?? "لم يتم التعيين"}"),
  //                 ],
  //               ),
  //             ),
  //           ),
  //           const SizedBox(width: 16),
  //           SizedBox(
  //             width: 100,
  //             child: ElevatedButton(
  //               onPressed: () => _showEditBudgetDialog(context, getCubit, model),
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: ConstColors.orange,
  //                 foregroundColor: Colors.white,
  //                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  //                 padding: const EdgeInsets.symmetric(vertical: 14),
  //               ),
  //               child: Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   const Icon(Icons.edit, size: 18),
  //                   const SizedBox(width: 6),
  //                   Text(
  //                     model.data.budget == null ? 'تعيين' : 'تعديل',
  //                     style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  Future<void> _showAddTimeDialog(GetProgrambyIDCubit getCubit) async {

    final timeFormat = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$');
    List<int> selectedDays = [];
    List<TimePeriod> tempPeriods = [];
    List<WorkTime> tempWorkTimes = [];

    TextEditingController startController = TextEditingController();
    TextEditingController endController = TextEditingController();
    int selectedPeriod = 1;
    int selectedStartAMPM = 1;
    int selectedEndAMPM = 1;

    await showDialog(
      context: context,
      builder: (ctx) {
        final screenWidth = MediaQuery.of(ctx).size.width;

        return MultiBlocProvider(
          providers: [
            BlocProvider(
            create: (context) => SetKCCDProgramWorkTimesCubit(),
            ),
          ],
          child: BlocConsumer<SetKCCDProgramWorkTimesCubit, SetKCCDProgramWorkTimesState>(
            listener: (context, state) {
              if (state is SetKCCDProgramWorkTimesSuccessState) {
                Navigator.pop(ctx);
                showTopLeftSnackbar(context, state.setKCCDProgramWorkTimesModel.message);
                getCubit.getProgrambyID();

              } else if (state is SetKCCDProgramWorkTimesErrorState) {
                showTopLeftSnackbar(context,state.error, isError: true);


              }
            },
            builder: (context, state) {
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: screenWidth < 500 ? screenWidth * 0.9 : 550),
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
                                  ' إضافة أوقات متاحة',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: ConstColors.darkBlue,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                /// ✅ قسم اختيار الأيام
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text("الأيام", style: TextStyle(fontWeight: FontWeight.w600)),
                                ),
                                const SizedBox(height: 8),
                                Card(
                                  elevation: 1,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: List.generate(7, (i) {
                                        const days = ['الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
                                        return FilterChip(
                                          label: Text(days[i], style: TextStyle()),
                                          selected: selectedDays.contains(i + 1),
                                          onSelected: (v) {
                                            setStateDialog(() {
                                              v ? selectedDays.add(i + 1) : selectedDays.remove(i + 1);
                                            });
                                          },
                                          selectedColor: ConstColors.darkBlue.withOpacity(0.2),
                                          backgroundColor: Colors.grey.shade100,
                                          checkmarkColor: ConstColors.darkBlue,
                                        );
                                      }),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),
                                Divider(),

                                /// ✅ الفترة والوقت
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(" الفترة الزمنية", style: TextStyle(fontWeight: FontWeight.w600)),
                                ),
                                const SizedBox(height: 8),

                                DropdownButtonFormField<int>(
                                  value: selectedPeriod,
                                  items: const [
                                    DropdownMenuItem(value: 1, child: Text("صباحًا")),
                                    DropdownMenuItem(value: 2, child: Text("مساءً")),
                                  ],
                                  onChanged: (val) => setStateDialog(() => selectedPeriod = val ?? 1),
                                  decoration: const InputDecoration(labelText: 'الفترة'),
                                ),
                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: startController,
                                        decoration: InputDecoration(
                                          labelText: "وقت البداية (HH:mm)",
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                          filled: true,
                                          fillColor: ConstColors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    DropdownButton<int>(
                                      value: selectedStartAMPM,
                                      items: const [
                                        DropdownMenuItem(value: 1, child: Text("AM")),
                                        DropdownMenuItem(value: 2, child: Text("PM")),
                                      ],
                                      onChanged: (v) => setStateDialog(() => selectedStartAMPM = v ?? 1),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: endController,
                                        decoration: InputDecoration(
                                          labelText: "وقت النهاية (HH:mm)",
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                          filled: true,
                                          fillColor: ConstColors.white,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    DropdownButton<int>(
                                      value: selectedEndAMPM,
                                      items: const [
                                        DropdownMenuItem(value: 1, child: Text("AM")),
                                        DropdownMenuItem(value: 2, child: Text("PM")),
                                      ],
                                      onChanged: (v) => setStateDialog(() => selectedEndAMPM = v ?? 1),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),

                                /// زر إضافة فترة
                                ElevatedButton.icon(
                                  onPressed: () {
                                    if (!timeFormat.hasMatch(startController.text) ||
                                        !timeFormat.hasMatch(endController.text)) {
                                      showTopLeftSnackbar(context,"أدخل وقتًا صحيحًا بالصيغة HH:mm", isError: true);

                                      // ScaffoldMessenger.of(context).showSnackBar(
                                      //   const SnackBar(content: Text("أدخل وقتًا صحيحًا بالصيغة HH:mm")),
                                      // );
                                      return;
                                    }
                                    setStateDialog(() {
                                      tempPeriods.add(TimePeriod(
                                        timePeriodID: selectedPeriod,
                                        startTime: startController.text,
                                        startPeriodId: selectedStartAMPM,
                                        endTime: endController.text,
                                        endPeriodId: selectedEndAMPM,
                                      ));
                                      startController.clear();
                                      endController.clear();
                                    });
                                  },
                                  icon: const Icon(Icons.add),
                                  label: const Text("إضافة الفترة"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ConstColors.darkBlue,
                                    foregroundColor: Colors.white,
                                  ),
                                ),

                                /// قائمة الفترات
                                ...tempPeriods.map((p) => Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            "${p.timePeriodID == 1 ? 'صباحًا' : 'مساءً'}: ${p.startTime} ${p.startPeriodId == 1 ? 'AM' : 'PM'} - ${p.endTime} ${p.endPeriodId == 1 ? 'AM' : 'PM'}",
                                            // style: GoogleFonts.tajawal(),
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          onPressed: () => setStateDialog(() => tempPeriods.remove(p)),
                                        ),
                                      ],
                                    ),
                                  ),
                                )),

                                const SizedBox(height: 16),
                                Divider(),

                                /// زر إضافة WorkTime إلى القائمة
                                ElevatedButton.icon(
                                  icon: const Icon(Icons.playlist_add),
                                  label: const Text("إضافة الوقت الحالي إلى القائمة"),
                                  onPressed: () {
                                    if (selectedDays.isEmpty || tempPeriods.isEmpty) {
                                      showTopLeftSnackbar(context,"اختر أيامًا وأضف فترات أولًا", isError: true);

                                      // ScaffoldMessenger.of(context).showSnackBar(
                                      //   const SnackBar(content: Text("اختر أيامًا وأضف فترات أولًا")),
                                      // );
                                      return;
                                    }
                                    setStateDialog(() {
                                      tempWorkTimes.add(WorkTime(
                                        weekDays: List.from(selectedDays),
                                        periods: List.from(tempPeriods),
                                      ));
                                      selectedDays.clear();
                                      tempPeriods.clear();
                                    });
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.teal,
                                    foregroundColor: Colors.white,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                /// عرض قائمة الأوقات المؤقتة
                                ...tempWorkTimes.asMap().entries.map((entry) {
                                  int index = entry.key;
                                  WorkTime wt = entry.value;

                                  final daysString = wt.weekDays.map((d) {
                                    const dayNames = ['الأحد', 'الإثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
                                    return dayNames[d - 1];
                                  }).join(", ");

                                  final periodsString = wt.periods.map((p) =>
                                  "${p.timePeriodID == 1 ? 'صباح' : 'مساء'}: ${p.startTime} ${p.startPeriodId == 1 ? 'AM' : 'PM'} - ${p.endTime} ${p.endPeriodId == 1 ? 'AM' : 'PM'}"
                                  ).join(" | ");

                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 4),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Text("أيام: $daysString\n$periodsString", ),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete, color: Colors.red),
                                            onPressed: () => setStateDialog(() => tempWorkTimes.removeAt(index)),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),

                                const SizedBox(height: 20),

                                /// أزرار الحفظ والإلغاء
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    customButton(
                                      text: 'إلغاء',
                                      icon: Icons.close,
                                      color: Colors.grey,
                                      textColor: Colors.white,
                                      iconColor: Colors.white,
                                      onPressed: () => Navigator.pop(ctx),
                                    ),
                                    const SizedBox(width: 10),
                                    ConditionalBuilder(
                                      condition: state is! SetKCCDProgramWorkTimesLodingState,
                                      builder: (context) =>  customButton(
                                        text: 'حفظ',
                                        icon: Icons.check,
                                        color: ConstColors.orange,
                                        textColor: Colors.white,
                                        iconColor: Colors.white,
                                        onPressed: () {
                                          if (tempWorkTimes.isEmpty) {
                                            showTopLeftSnackbar(context,"لم يتم إضافة أي وقت بعد", isError: true);

                                            // ScaffoldMessenger.of(context).showSnackBar(
                                            //   const SnackBar(content: Text("لم يتم إضافة أي وقت بعد")),
                                            // );
                                            return;
                                          }
                                          SetKCCDProgramWorkTimesCubit.get(context).setKCCDProgramWorkTimes(
                                            workTimes: tempWorkTimes,
                                          );

                                        },
                                      ),
                                      fallback: (context) => Center(
                                        child: CircularProgressIndicator(
                                          color: ConstColors.orange,
                                        ),

                                    ),
                                    ),],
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
          ),
        );
      },
    );
  }


  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => GetProgrambyIDCubit()..getProgrambyID(),

      child: Builder(
        builder: (context) {
          final getCubit = GetProgrambyIDCubit.get(context); // ✅ خزنا الكيوبت هون

          return BlocConsumer<GetProgrambyIDCubit,GetProgrambyIDState>(

            listener: (context, state) {

            },
            builder: (context, state) {
              return  Directionality(
                textDirection: TextDirection.rtl,
                child: ConditionalBuilder(
                  condition:  state is! GetProgrambyIDLoadingState,
                  builder:(context) {
                    final model =GetProgrambyIDCubit.get(context).programbyIDModel;
                    SetMaxVolunteersModel modelVolunteers;
                    return Scaffold(
                      backgroundColor: Colors.grey.shade50,
                      appBar: AppBar(
                        backgroundColor: ConstColors.darkBlue,
                        title: Text(
                          // widget.program.title,
                          model.data.ProgramName,
                          style: TextStyle(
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
                                style: TextStyle(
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
                                  buildInfoItem(
                                    icon: Icons.flag,
                                    label: "اسم البرنامج",
                                    // value: widget.program.title,
                                    value: model.data.ProgramName
                                  ),
                                  const SizedBox(height: 20),
                                  buildInfoItem(
                                    icon: Icons.admin_panel_settings,
                                    label: "اسم الأدمن",
                                    value: model.data.Admin,
                                  ),
                                  const SizedBox(height: 20),
                                  buildInfoItem(
                                    icon: Icons.groups,
                                    label: "عدد المتطوعين في البرنامج",
                                    // value: numParticipants.toString(),
                                    value: '${model.data.ActualVolunteers}',
                                  ),
                                  const SizedBox(height: 20),
                                  _buildVolunteersSection(model,getCubit),
                                  const SizedBox(height: 20),
                                  _buildWorkTimesSection (model,getCubit),
                                  const SizedBox(height: 20),
                                  // _buildBudgetSection(context, model, getCubit),
                                  // إضافة قسم الميزانية
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } ,
                  fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,

                ),
              );
            },
          );
        }
      ),
    );
  }



  Widget _buildVolunteersSection(GetProgrambyIDModel model,GetProgrambyIDCubit getCubit) {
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
                        "العدد الأقصى للمتطوعين في البرنامج",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        model.data.MaxVolunteers == 0 ? "لم يتم التعيين" :  model.data.MaxVolunteers.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: model.data.MaxVolunteers == 0 ? Colors.grey : ConstColors.darkBlue,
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
            onPressed: () {
              _showEditVolunteersDialog( getCubit, model);
            },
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
                model.data.MaxVolunteers == 0 ?
                Text(
                  'تعيين',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ) :
                Text(
                  'تعديل',
                  style: TextStyle(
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
  Widget _buildWorkTimesSection(GetProgrambyIDModel model,GetProgrambyIDCubit getCubit) {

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
                      Text("الأوقات المتاحة", style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                      const SizedBox(height: 4),

                      if (model.data.WorkTimes.isEmpty)
                        Text("لم يتم التعيين", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey))
                      else
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: model.data.WorkTimes.map((time) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                time,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                )

              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 100,
          child: ElevatedButton(

            onPressed:
                () {
              _showAddTimeDialog(getCubit );
            },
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
                  model.data.WorkTimes.isEmpty ? 'إضافة' : 'تعديل',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 5),
        model.data.WorkTimes.isEmpty ? SizedBox()
            :
        BlocProvider(
          create: (context) => ClearKCCDProgramWorkTimesCubit(),
          child:  BlocConsumer<ClearKCCDProgramWorkTimesCubit, ClearKCCDProgramWorkTimesState>(
            listener: (context, state) {
              if (state is ClearKCCDProgramWorkTimesSuccessState) {
                Navigator.of(context).pop(); // إغلاق النافذة
                   getCubit.getProgrambyID();
                showTopLeftSnackbar(context, ClearKCCDProgramWorkTimesCubit.get(context).clearKCCDProgramWorkTimesModel!.message);
              } else if (state is ClearKCCDProgramWorkTimesErrorState) {
                Navigator.of(context).pop(); // إغلاق النافذة
                showTopLeftSnackbar(context, state.error, isError: true);
              }
            },
            builder: (context, state) {
              return  SizedBox(
                width: 100,
                child: Tooltip(
                  message: 'حذف الأوقات المتاحة المعينة',

                  child: ElevatedButton(

                    onPressed:
                        () {
                          showCustomDialog(
                            customHeight: 300,
                            customWidth: 300,
                            context: context,
                            title: "تأكيد حذف الأوقات المتاحة المعينة",
                            contentBuilder: (_) => [
                              const Text("هل أنت متأكد أنك تريد حذف الأوقات المتاحة المعينة؟",
                                  style: TextStyle(fontSize: 16)),
                            ],
                            primaryButtonText: "تأكيد",
                            primaryButtonIcon: Icons.check,
                            primaryButtonAction: () {
                              ClearKCCDProgramWorkTimesCubit.get(context).clearKCCDProgramWorkTimes();
                            },
                            secondaryButtonText: "تجاهل",
                            secondaryButtonIcon: Icons.cancel,
                            secondaryButtonAction: () {
                              Navigator.of(context).pop(); // فقط أغلق النافذة
                            },
                          );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.delete_forever, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'حذف' ,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
// دالة لبناء قسم الميزانية
  // دالة مساعدة لعنصر الميزانية
  Widget _buildBudgetItem(String label, num value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        "$label: ${value.toString()} ر.س",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: ConstColors.darkBlue,
        ),
      ),
    );
  }
}

class TimePeriod {
  int timePeriodID;
  String startTime;
  int startPeriodId;
  String endTime;
  int endPeriodId;

  TimePeriod({
    required this.timePeriodID,
    required this.startTime,
    required this.startPeriodId,
    required this.endTime,
    required this.endPeriodId,
  });

  Map<String, dynamic> toJson() {
    return {
      'TimePeriodID': timePeriodID,
      'StartTime': startTime,
      'StartPeriodId': startPeriodId,
      'EndTime': endTime,
      'EndPeriodId': endPeriodId,
    };
  }

}

class WorkTime {
  List<int> weekDays;
  List<TimePeriod> periods;

  WorkTime({required this.weekDays, required this.periods});

  Map<String, dynamic> toJson() {
    return {
      'WeekDays': weekDays,
      'Periods': periods.map((p) => p.toJson()).toList(),
    };
  }


}