import 'dart:ui' as material;

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Save_thing.dart';
import '../../bloc/GetAllSponsorshipTasks cubit/GetAllSponsorshipTasks_cubit.dart';
import '../../bloc/GetAllSponsorshipTasks cubit/GetAllSponsorshipTasks_state.dart';
import '../../component/components.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../component/dialog_component.dart';
import '../../constant/strings.dart';
import 'FamilyProfileScreenforSponsorshipAdminTasksInspectionRequestsScreen.dart';

class SponsorshipAdminTasksInspectionRequestsScreen extends StatefulWidget {
  const SponsorshipAdminTasksInspectionRequestsScreen({super.key});

  @override
  State<SponsorshipAdminTasksInspectionRequestsScreen> createState() =>
      _SponsorshipAdminTasksInspectionRequestsScreenState();
}

class _SponsorshipAdminTasksInspectionRequestsScreenState
    extends State<SponsorshipAdminTasksInspectionRequestsScreen>
    with SingleTickerProviderStateMixin {

  TabController? _tabController;

  // final List<Map<String, String>> stores = [];
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    Future.delayed(Duration.zero, () {
      GetAllSponsorshipTasksCubit.get(context)
          .getAllSponsorshipTasks(status: 'assigned');
    });


    _tabController!.addListener(() {
      if (_tabController!.indexIsChanging) return;

      String status;
      switch (_tabController!.index) {
        case 0:
          status = 'assigned';
          break;
        case 1:
          status = 'in_progress';
          break;
        case 2:
          status = 'completed';
          break;

        default:
          status = 'assigned';
      }

      GetAllSponsorshipTasksCubit.get(context).getAllSponsorshipTasks(
        status: status
      );});

  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  // String getTaskStatusText(String status) {
  //   switch (status) {
  //     case 'assigned':
  //       return 'قيد الانتظار';
  //     case 'in_progress':
  //       return 'قيد التنفيذ';
  //     case 'completed':
  //       return 'منفذة';
  //     default:
  //       return 'غير معروف';
  //   }
  // }
  // String getTaskStatusColor(String status) {
  //   switch (status) {
  //     case 'assigned':
  //       return 'قيد الانتظار';
  //     case 'in_progress':
  //       return 'قيد التنفيذ';
  //     case 'completed':
  //       return 'منفذة';
  //     default:
  //       return 'غير معروف';
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: material.TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("مهام طلبات الكشف"),
          automaticallyImplyLeading: false,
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
                      Tab(text: 'المهام قيد التنفيذ'),
                      Tab(text: 'المهام المنفذة'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      buildPendingTasksTab(context, 'assigned'),
                      buildPendingTasksTab(context,'in_progress'),
                      buildPendingTasksTab(context, 'completed'),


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

  Widget buildPendingTasksTab(BuildContext context,String status) {
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<GetAllSponsorshipTasksCubit, GetAllSponsorshipTasksState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 1),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 1122,
              height: screenHeight * 0.76,
              child: Column(
                children: [
                  buildCustomTableHeader([
                    // CustomTableCell(
                    //   text: ConstStrings.TaskName,
                    //   textColor: ConstColors.darkBlue,
                    // ),
                    // Container(
                    //   width: 300,
                    //   padding: const EdgeInsets.all(12),
                    //   alignment: Alignment.centerRight,
                    //   child: Text(
                    //     ConstStrings.TaskDescription,
                    //     style: TextStyle(
                    //         fontSize: 14, color: ConstColors.darkBlue),
                    //   ),
                    // ),
                    // CustomTableCell(
                    //   text: "تاريخ الانتهاء",
                    //   textColor: ConstColors.darkBlue,
                    // ),
                    // CustomTableCell(
                    //   text: "",
                    //   isIcon: true,
                    // ),
                    CustomTableCell(text: "اسم الوصي", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
                    // CustomTableCell(text: "تاريخ إنشاء طلب الكشف", textColor: ConstColors.darkBlue),
                    CustomTableCell(text: "التاريخ الأقصى لإنهاء المهمة", textColor: ConstColors.darkBlue),

                    CustomTableCell(text: "", isIcon: true),
                    CustomTableCell(text: "", isIcon: true),

                  ]),
                  const SizedBox(height: 4),
                  ConditionalBuilder(
                    condition: state is GetAllSponsorshipTasksSuccessState,
                    builder: (context) {
                      final cubit =GetAllSponsorshipTasksCubit.get(context);
                      final list = cubit.getAllSponsorshipTasksModel.data;

                      if (list.isEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            SizedBox(height: 200,),
                            Center(child: Text(" لا توجد مهام للكشف ")),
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
                                CustomTableCell(text: task.trusteeInformation.threePartName),
                                CustomTableCell(text: task.sectorName),
                                CustomTableCell(text: task.volunteerTeamCount.toString()),
                                if(task.status=="assigned")
                                CustomTableCell(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.orange.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child:  Text(
                                      'قيد الانتظار',


                                      style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                if(task.status=="in_progress")
                                  CustomTableCell(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child:  Text(
                                      'قيد التنفيذ',


                                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                if(task.status=="completed")
                                  CustomTableCell(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.green.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child:  Text(
                                       'منفذة',


                                        style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ),
                                // CustomTableCell(text: task.detectionDate),

                                CustomTableCell(text: task.dueDate),
                                CustomTableCell(
                                  child: IconButton(
                                    icon: const Icon(Icons.info_outline, color: ConstColors.orange),
                                    tooltip: 'عرض التفاصيل',
                                    onPressed: () {
                                      saveThing.sponsorshipTask_Id=task.id;


                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => const FamilyFileScreen(),
                                        ),
                                      );
                                    },
                                  ),
                                  isIcon: true,
                                ),
                                // BlocProvider(
                                //   create: (context) => DeleteTaskCubit(),
                                //
                                //   child: BlocConsumer<DeleteTaskCubit, DeleteTaskState>(
                                //     listener: (context, state) {
                                //       if (state is DeleteTaskSuccessState) {
                                //         Navigator.of(context).pop(); // إغلاق النافذة
                                //         GetMyCreatedTasksCubit.get(context).getMyCreatedTasks(status: status);
                                //         showTopLeftSnackbar(context, DeleteTaskCubit.get(context).deleteTaskModel!.message);
                                //       } else if (state is DeleteTaskErrorState) {
                                //         Navigator.of(context).pop(); // إغلاق النافذة
                                //         showTopLeftSnackbar(context, state.error, isError: true);
                                //       }
                                //     },
                                //     builder:(context, state){
                                //       return CustomTableCell(
                                //         child: Tooltip(
                                //           message: ConstStrings.DeleteTask,
                                //           child: IconButton(
                                //             icon: const Icon(Icons.delete, color: Colors.red),
                                //             onPressed: () {
                                //               saveThing.task_Id=task.id;
                                //
                                //               showCustomDialog(
                                //                 customHeight: 250,
                                //                 customWidth: 250,
                                //                 context: context,
                                //                 title: "تأكيد حذف المهمة",
                                //                 contentBuilder: (_) => [
                                //                   const Text("هل أنت متأكد من حذف هذه المهمة؟",
                                //                       style: TextStyle(fontSize: 16)),
                                //                 ],
                                //                 primaryButtonText: "تأكيد",
                                //                 primaryButtonIcon: Icons.check,
                                //                 primaryButtonAction: () {
                                //                   DeleteTaskCubit.get(context).deleteTask();
                                //                 },
                                //                 secondaryButtonText: "تجاهل",
                                //                 secondaryButtonIcon: Icons.cancel,
                                //                 secondaryButtonAction: () {
                                //                   Navigator.of(context).pop(); // فقط أغلق النافذة
                                //                 },
                                //               );
                                //             },
                                //           ),
                                //         ),
                                //         isIcon: true,
                                //       );
                                //     },
                                //   ),
                                // ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                    fallback: (context) {
                      if (state is GetAllSponsorshipTasksLoadingState) {
                        return const Center(child: CircularProgressIndicator(color: ConstColors.darkBlue));
                      } else if (state is GetAllSponsorshipTasksErrorState) {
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

//   late TabController _tabController;
//
//   final List<Map<String, dynamic>> pendingRequests = [
//     {
//       "sponsor": "أحمد عبد الله",
//       "sector": "دمشق - المزة",
//       "volunteersCount": 3,
//       "status": "معلقة"
//     },
//     {
//       "sponsor": "ليلى صالح",
//       "sector": "ريف دمشق - صحنايا",
//       "volunteersCount": 2,
//       "status": "معلقة"
//     },
//   ];
//
//   final List<Map<String, dynamic>> inProgressRequests = [
//     {
//       "sponsor": "منى العلي",
//       "sector": "حمص - حي النزهة",
//       "volunteersCount": 4,
//       "status": "قيد التنفيذ"
//     },
//     {
//       "sponsor": "ياسر الخطيب",
//       "sector": "حلب - الصالحين",
//       "volunteersCount": 3,
//       "status": "قيد التنفيذ"
//     },
//   ];
//
//   final List<Map<String, dynamic>> completedRequests = [
//     {
//       "sponsor": "خالد مصطفى",
//       "sector": "دمشق - البرامكة",
//       "volunteersCount": 5,
//       "status": "منفذة",
//       "inspectionDate": "2025-07-01"
//     },
//     {
//       "sponsor": "سارة ياسين",
//       "sector": "دمشق - الميدان",
//       "volunteersCount": 4,
//       "status": "منفذة",
//       "inspectionDate": "2025-07-05"
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 3, vsync: this);
//   }
//
//
//   Widget buildPendingRequestTable() {
//     return ListView.builder(
//       itemCount: pendingRequests.length,
//       itemBuilder: (context, index) {
//         final request = pendingRequests[index];
//         return buildCustomTableRow(
//           cells: [
//             CustomTableCell(text: request['sponsor']),
//             CustomTableCell(text: request['sector']),
//             CustomTableCell(text: "${request['volunteersCount']}"),
//             CustomTableCell(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.orange.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   "معلقة",
//                   style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//             CustomTableCell(
//               child: IconButton(
//                 icon: const Icon(Icons.info_outline, color: ConstColors.orange),
//                 tooltip: 'عرض التفاصيل',
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const FamilyFileScreen(),
//                     ),
//                   );
//                 },
//               ),
//               isIcon: true,
//             ),
//             CustomTableCell(
//               child: IconButton(
//                 icon: const Icon(Icons.delete, color: Colors.red),
//                 tooltip: 'حذف الطلب',
//                 onPressed: () {
//                   showCustomDialog(
//                     context: context,
//                     title: "تأكيد الحذف",
//                     contentBuilder: (_) => const [
//                       Text("هل أنت متأكد من حذف هذا الطلب؟", style: TextStyle(fontSize: 16)),
//                     ],
//                     primaryButtonText: "تأكيد",
//                     primaryButtonIcon: Icons.check,
//                     primaryButtonAction: () {
//                       setState(() {
//                         pendingRequests.removeAt(index);
//                       });
//                       Navigator.of(context).pop();
//                     },
//                     secondaryButtonText: "إلغاء",
//                     secondaryButtonIcon: Icons.cancel,
//                     secondaryButtonAction: () {
//                       Navigator.of(context).pop();
//                     },
//                   );
//                 },
//               ),
//               isIcon: true,
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   Widget buildInProgressRequestTable() {
//     return ListView.builder(
//       itemCount: inProgressRequests.length,
//       itemBuilder: (context, index) {
//         final request = inProgressRequests[index];
//         return buildCustomTableRow(
//           cells: [
//             CustomTableCell(text: request['sponsor']),
//             CustomTableCell(text: request['sector']),
//             CustomTableCell(text: "${request['volunteersCount']}"),
//             CustomTableCell(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.blue.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   "قيد التنفيذ",
//                   style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//             CustomTableCell(
//               child: IconButton(
//                 icon: const Icon(Icons.info_outline, color: ConstColors.orange),
//                 tooltip: 'عرض التفاصيل',
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const FamilyFileScreen(),
//                     ),
//                   );
//                 },
//               ),
//               isIcon: true,
//             ),
//             // لا زر حذف في قيد التنفيذ (يمكنك حذف الخلية إذا تريد)
//             CustomTableCell(text: ""), // خليها فارغة لو حابب
//           ],
//         );
//       },
//     );
//   }
//
//   Widget buildCompletedRequestTable() {
//     return ListView.builder(
//       itemCount: completedRequests.length,
//       itemBuilder: (context, index) {
//         final request = completedRequests[index];
//         return buildCustomTableRow(
//           cells: [
//             CustomTableCell(text: request['sponsor']),
//             CustomTableCell(text: request['sector']),
//             CustomTableCell(text: "${request['volunteersCount']}"),
//             CustomTableCell(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
//                 decoration: BoxDecoration(
//                   color: Colors.green.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   "منفذة",
//                   style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//             CustomTableCell(text: request['inspectionDate']),
//             CustomTableCell(
//               child: IconButton(
//                 icon: const Icon(Icons.info_outline, color: ConstColors.orange),
//                 tooltip: 'عرض التفاصيل',
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const FamilyFileScreen(),
//                     ),
//                   );
//                 },
//               ),
//               isIcon: true,
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           title: const Text("طلبات الكشف"),
//           bottom: PreferredSize(
//             preferredSize: const Size.fromHeight(kToolbarHeight),
//             child: Container(
//               color: Colors.white,
//               child: TabBar(
//                 controller: _tabController,
//                 isScrollable: true,
//                 indicatorColor: ConstColors.orange,
//                 labelColor: ConstColors.darkBlue,
//                 unselectedLabelColor: Colors.grey,
//                 labelPadding: const EdgeInsets.symmetric(horizontal: 20),
//                 indicatorPadding: const EdgeInsets.symmetric(horizontal: 10),
//                 tabs: const [
//                   Tab(text: "المعلقة"),
//                   Tab(text: "قيد التنفيذ"),
//                   Tab(text: "المنفذة"),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         body: TabBarView(
//           controller: _tabController,
//           children: [
//             // معلقة
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   buildCustomTableHeader([
//                     CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "", isIcon: true),
//                     CustomTableCell(text: "", isIcon: true),
//                   ]),
//                   const SizedBox(height: 8),
//                   Expanded(child: buildPendingRequestTable()),
//                 ],
//               ),
//             ),
//
//             // قيد التنفيذ
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   buildCustomTableHeader([
//                     CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "", isIcon: true),
//                     CustomTableCell(text: "", isIcon: true),
//                   ]),
//                   const SizedBox(height: 8),
//                   Expanded(child: buildInProgressRequestTable()),
//                 ],
//               ),
//             ),
//
//             // منفذة
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   buildCustomTableHeader([
//                     CustomTableCell(text: "اسم المعيل", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "القطاع", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "عدد المتطوعين", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "الحالة", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "تاريخ الكشف", textColor: ConstColors.darkBlue),
//                     CustomTableCell(text: "", isIcon: true),
//                   ]),
//                   const SizedBox(height: 8),
//                   Expanded(child: buildCompletedRequestTable()),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
}
