
import 'dart:ui' as material;

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Save_thing.dart';
import '../../bloc/getAllTasks cubit/getAllTasks_cubit.dart';
import '../../bloc/getAllTasks cubit/getAllTasks_state.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../Volunteer Admin/VolunteerAdminTaskDetailsScreen.dart';

class AdminTasksVolunteerScreen extends StatefulWidget {
  const AdminTasksVolunteerScreen({super.key});

  @override
  State<AdminTasksVolunteerScreen> createState() =>
      _AdminTasksVolunteerScreenState();
}

class _AdminTasksVolunteerScreenState
    extends State<AdminTasksVolunteerScreen>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  String? selectedProgram = 'الكل'; // ⬅️ جديد
  String? selectedStatus = 'to_do'; // ⬅️ جديد

  // ⬇️ جديد: قائمة البرامج
  final Map<String, int> programOptions = {
    'الكل': 0,
    'برامج المتطوعين': 1,
    'برامج الكفالة': 2,
    'دورات الكبار': 3,
    'دورات الصغار': 4,
    'المكتبة': 5,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);

    Future.delayed(Duration.zero, () {
      getAllTasksCubit.get(context).getAllTasks(
        status: 'to_do',
        program_id: null, // ⬅️ الكل يعني null
      );
    });

    _tabController!.addListener(() {
      if (_tabController!.indexIsChanging) return;

      String status;
      switch (_tabController!.index) {
        case 0:
          status = 'to_do';
          break;
        case 1:
          status = 'not_ready';
          break;
        case 2:
          status = 'in_progress';
          break;
        case 3:
          status = 'done';
          break;
        default:
          status = 'to_do';
      }

      selectedStatus = status; // ⬅️ حفظ الحالة

      // ⬇️ تحديث: إرسال الفلترين معاً
      getAllTasksCubit.get(context).getAllTasks(
        status: status,
        program_id: selectedProgram == 'الكل' ? null : programOptions[selectedProgram],
      );
    });
  }

  // ⬇️ جديد: دالة لتغيير البرنامج
  void _onProgramChanged(String? newProgram) {
    setState(() {
      selectedProgram = newProgram;
    });

    getAllTasksCubit.get(context).getAllTasks(
      status: selectedStatus ?? 'to_do',
      program_id: newProgram == 'الكل' ? null : programOptions[newProgram],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: material.TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("مهام المتطوعين"),
          automaticallyImplyLeading: false,
          // ⬇️ جديد: إضافة Dropdown في AppBar
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButton<String>(
                value: selectedProgram,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                dropdownColor: ConstColors.darkBlue,
                style: const TextStyle(color: Colors.white),
                onChanged: _onProgramChanged,
                items: programOptions.keys.map((String program) {
                  return DropdownMenuItem<String>(
                    value: program,
                    child: Text(program),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 700,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: ConstColors.darkBlue,
                    indicatorColor: ConstColors.darkBlue,
                    dividerColor: Colors.white,
                    tabs: const [
                      Tab(text: 'المهام قيد الانتظار'),
                      Tab(text: 'المهام غير الجاهزة'),
                      Tab(text: 'المهام قيد التنفيذ'),
                      Tab(text: 'المهام المنفذة'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      buildPendingTasksTab(context, 'to_do'),
                      buildPendingTasksTab(context,'not_ready'),
                      buildPendingTasksTab(context,'in_progress'),
                      buildPendingTasksTab(context, 'done'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget buildPendingTasksTab(BuildContext context, String status) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<getAllTasksCubit, getAllTasksState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 1100, // ⬅️ زيدي العرض
              height: screenHeight * 0.76,
              child: Column(
                children: [
                  buildCustomTableHeader([
                    // ⬇️ جديد: عمود البرنامج
                    // CustomTableCell(
                    //   text: "البرنامج",
                    //   textColor: ConstColors.darkBlue,
                    // ),
                    CustomTableCell(
                      text: ConstStrings.TaskName,
                      textColor: ConstColors.darkBlue,
                    ),
                    // Container(
                    //   width: 300,
                    //   padding: const EdgeInsets.all(12),
                    //   alignment: Alignment.centerRight,
                    //   child: Text(
                    //     ConstStrings.TaskName,
                    //     style: TextStyle(
                    //         fontSize: 14, color: ConstColors.darkBlue),
                    //   ),
                    // ),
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
                  ConditionalBuilder(
                    condition: state is getAllTasksSuccessState,
                    builder: (context) {
                      final cubit = getAllTasksCubit.get(context);
                      final list = cubit.GetAllTasksModel.data.tasks;

                      if (list.isEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 200),
                            Center(child: Text(" لا توجد مهام ")),
                          ],
                        );
                      }

                      return SizedBox(
                        height: screenHeight * 0.7,
                        child: ListView.builder(
                          itemCount: list.length,
                          itemBuilder: (context, index) {
                            final task = list[index];

                            return buildCustomTableRow(
                              cells: [
                                // // ⬇️ جديد: عرض اسم البرنامج
                                // CustomTableCell(
                                //   text: task.programInfo.name,
                                //
                                // ),
                                // Container(
                                //   width: 300,
                                //   padding: const EdgeInsets.all(12),
                                //   alignment: Alignment.centerRight,
                                //   child: Text(
                                //     task.programInfo.name,
                                //     style: const TextStyle(
                                //         fontSize: 14, color: Colors.black),
                                //   ),
                                // ),

                                CustomTableCell(text: task.taskDetails.title),
                                Container(
                                  width: 300,
                                  padding: const EdgeInsets.all(12),
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    task.taskDetails.description,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.black),
                                  ),
                                ),
                                CustomTableCell(text: task.taskDetails.dueDate),
                                Container(
                                    width: 200,
                                    padding: const EdgeInsets.all(12),
                                    alignment: Alignment.center,
                                    child: TextButton(
                                      onPressed: () {
                                        saveThing.task_Id = task.id;
                                        Navigat_To(context, VolunteerAdminTaskDetailsScreen());
                                      },
                                      child: Text(
                                        ConstStrings.ViewDetails,
                                        style: TextStyle(
                                            fontSize: 14,
                                            color: ConstColors.orange,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    )
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                    fallback: (context) {
                      if (state is getAllTasksLoadingState) {
                        return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                      } else if (state is getAllTasksErrorState) {
                        return Center(child: Text("حدث خطأ: ${state.error}"));
                      }
                      return const SizedBox();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  // Widget buildPendingTasksTab(BuildContext context,String status) {
  //   final screenHeight = MediaQuery.of(context).size.height;
  //
  //   return BlocBuilder<getAllTasksCubit, getAllTasksState>(
  //     builder: (context, state) {
  //       return Padding(
  //         padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
  //         child: SingleChildScrollView(
  //           scrollDirection: Axis.horizontal,
  //           child: SizedBox(
  //             width: 1000,
  //             height: screenHeight * 0.76,
  //             child: Column(
  //               children: [
  //                 buildCustomTableHeader([
  //                   CustomTableCell(
  //                     text: ConstStrings.TaskName,
  //                     textColor: ConstColors.darkBlue,
  //                   ),
  //                   Container(
  //                     width: 300,
  //                     padding: const EdgeInsets.all(12),
  //                     alignment: Alignment.centerRight,
  //                     child: Text(
  //                       ConstStrings.TaskDescription,
  //                       style: TextStyle(
  //                           fontSize: 14, color: ConstColors.darkBlue),
  //                     ),
  //                   ),
  //                   CustomTableCell(
  //                     text: "تاريخ الانتهاء",
  //                     textColor: ConstColors.darkBlue,
  //                   ),
  //                   CustomTableCell(
  //                     text: "",
  //                     isIcon: true,
  //                   ),
  //                 ]),
  //                 const SizedBox(height: 4),
  //                 ConditionalBuilder(
  //                   condition: state is getAllTasksSuccessState,
  //                   builder: (context) {
  //                     final cubit = getAllTasksCubit.get(context);
  //                     final list = cubit.GetAllTasksModel.data.tasks;
  //
  //                     if (list.isEmpty) {
  //                       return Column(
  //                         mainAxisAlignment: MainAxisAlignment.center,
  //                         crossAxisAlignment: CrossAxisAlignment.center,
  //
  //                         children: [
  //                           SizedBox(height: 200,),
  //                           Center(child: Text(" لا توجد مهام ")),
  //                         ],
  //                       );
  //                     }
  //
  //                     return SizedBox(
  //                       height: screenHeight * 0.7,
  //                       child: ListView.builder(
  //                         itemCount: list.length,
  //                         itemBuilder: (context, index) {
  //                           final task = list[index];
  //
  //                           return buildCustomTableRow(
  //                             cells: [
  //                               CustomTableCell(text: task.taskDetails.title),
  //                               Container(
  //                                 width: 300,
  //                                 padding: const EdgeInsets.all(12),
  //                                 alignment: Alignment.centerRight,
  //                                 child: Text(
  //                                   task.taskDetails.description,
  //                                   style: const TextStyle(
  //                                       fontSize: 14, color: Colors.black),
  //                                 ),
  //                               ),
  //                               CustomTableCell(text: task.taskDetails.dueDate),
  //                               Container(
  //                                 width: 200,
  //                                 padding: const EdgeInsets.all(12),
  //                                 alignment: Alignment.center,
  //                                 child: TextButton(
  //                                   onPressed: () {
  //                                     saveThing.task_Id=task.id;
  //
  //                                     Navigat_To(context,
  //                                         VolunteerAdminTaskDetailsScreen());
  //                                   },
  //                                   child: Text(
  //                                     ConstStrings.ViewDetails,
  //                                     style: TextStyle(
  //                                         fontSize: 14,
  //                                         color: ConstColors.orange,
  //                                         fontWeight: FontWeight.normal),
  //                                   ),
  //                                 )
  //
  //
  //
  //
  //                               ),
  //                             ],
  //                           );
  //                         },
  //                       ),
  //                     );
  //                   },
  //                   fallback: (context) {
  //                     if (state is getAllTasksLoadingState) {
  //                       return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
  //                     } else if (state is getAllTasksErrorState) {
  //                       return Center(child: Text("حدث خطأ: ${state.error}"));
  //                     }
  //                     return const SizedBox();
  //                   },
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

}