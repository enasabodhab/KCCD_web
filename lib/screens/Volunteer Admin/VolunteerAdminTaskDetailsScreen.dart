import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kccd_web/bloc/GetTaskByID%20cubit/GetTaskByID_cubit.dart';

import '../../bloc/GetTaskByID cubit/GetTaskByID_state.dart';
import '../../component/card_component.dart';
import '../../constant/colors.dart';

class VolunteerAdminTaskDetailsScreen extends StatefulWidget {

  const VolunteerAdminTaskDetailsScreen({super.key});

  @override
  State<VolunteerAdminTaskDetailsScreen> createState() => _VolunteerAdminTaskDetailsScreenState();
}

class _VolunteerAdminTaskDetailsScreenState extends State<VolunteerAdminTaskDetailsScreen> {
  // بيانات المهمة
  List<String> volunteers = [
    "سامي أحمد",
    "ليلى حسين",
    "مريم علي",
    "كريم صالح",
    "سامي أحمد",
    "ليلى حسين",
    "مريم علي",
    "كريم صالح",
    "سامي أحمد",
    "ليلى حسين",
    "مريم علي",
    "كريم صالح",
  ]; // مثال قائمة المتطوعين
  Color _getStatusColor(String status) {
    switch (status) {
      case 'to_do':
        return Colors.grey;
      case 'in_progress':
        return Colors.blue;
      case 'done':
        return Colors.green;
      case 'not_ready':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
  String getTaskStatusText(String status) {
    switch (status) {
      case 'to_do':
        return 'قيد الانتظار';
      case 'in_progress':
        return 'قيد التنفيذ';
      case 'done':
        return 'منفذة';
      case 'not_ready':
        return 'غير جاهزة';
      default:
        return 'غير معروف';
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetTaskByIDCubit()..getTaskByID(),
      child: BlocConsumer<GetTaskByIDCubit,GetTaskByIDState>(
        listener: (context, state) {
        },
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child:ConditionalBuilder(
              condition:  state is! GetTaskByIDLoadingState,
              builder:(context) {
                final model =GetTaskByIDCubit.get(context).getTaskByIDModel;
                return  Scaffold(
                  backgroundColor: Colors.grey.shade50,
                  appBar: AppBar(
                    titleSpacing: 0, // مهم عشان يبدا العنوان من أقصى اليمين
                    title: const Text('تفاصيل المهمة'),
                    // Padding(
                    //   padding: const EdgeInsets.only(right: 16),
                    //   child: Text(
                    //     'تفاصيل المهمة',
                    //     style: TextStyle(
                    //       color: Colors.white,
                    //       fontWeight: FontWeight.bold,
                    //       fontSize: 22,
                    //     ),
                    //     textAlign: TextAlign.right,
                    //   ),
                    // ),
                    centerTitle: false, // يبعد العنوان عن المنتصف

                  ),
                  body: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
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
                              // buildInfoItem(
                              //   icon: Icons.flag,
                              //   label: "البرنامج الذي أٌضيفت المهمة له",
                              //   value: model.,
                              // ),
                              // const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.admin_panel_settings,
                                label: "اسم المدير الذي أضاف المهمة",
                                value: model.createdBy,
                              ),
                              const SizedBox(height: 20),

                              buildInfoItem(
                                icon: Icons.task_alt,
                                label: "اسم المهمة",
                                value: model.title,
                              ),
                              const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.description,
                                label: "وصف المهمة",
                                value: model.description,
                              ),
                              const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.help_outline,
                                label: "حالة المهمة",
                                value: getTaskStatusText(model.status),
                              ),
                              const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.date_range_outlined,
                                label: "تاريخ بدء المهمة",
                                value: model.assignedAt,
                              ),
                              const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.date_range_outlined,
                                label: "تاريخ انتهاء المهمة",
                                value: model.dueDate,
                              ),
                              const SizedBox(height: 20),
                              buildInfoItem(
                                icon: Icons.people_outline,
                                label: " عدد المتطوعين المشاركين بالمهمة",
                                value: '${model.totalAssigned}',
                              ),
                              const SizedBox(height: 30),

                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "حالة تفاعل المتطوعين مع المهمة",
                                  style: GoogleFonts.cairo(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: ConstColors.darkBlue,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),

                              Align(
                                alignment: Alignment.centerRight,

                                child: Wrap(
                                  spacing: 12,
                                  runSpacing: 12,
                                  children: [
                                    buildStatusCard(
                                      label: "عدد المتطوعين الذين لم يتفاعلوا بعد",
                                      count: model.noActionYetCount,
                                      color: Colors.grey.shade400,
                                      icon: Icons.hourglass_empty,
                                      width: (MediaQuery.of(context).size.width - 64) / 2, // حساب تلقائي لعرض الكرت
                                    ),
                                    buildStatusCard(
                                      label: "عدد المتطوعين الذين ينفذون المهمة",
                                      count: model.inProgressCount,
                                      color: Colors.blue.shade300,
                                      icon: Icons.work_outline,
                                      width: (MediaQuery.of(context).size.width - 64) / 2,
                                    ),
                                    buildStatusCard(
                                      label: "عدد المتطوعين الذين أكملوا المهمة",
                                      count: model.doneCount,
                                      color: Colors.green.shade400,
                                      icon: Icons.check_circle_outline,
                                      width: (MediaQuery.of(context).size.width - 64) / 2,
                                    ),
                                    buildStatusCard(
                                      label: "عدد المتطوعين الذين ليسوا جاهزين بعد",
                                      count: model.notReadyCount,
                                      color: Colors.red.shade300,
                                      icon: Icons.block,
                                      width: (MediaQuery.of(context).size.width - 64) / 2,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // عنوان المتطوعين
                              // Align(
                              //   alignment: Alignment.centerRight,
                              //   child: Text(
                              //     "أسماء المتطوعون المشاركون بالمهمة",
                              //     style: GoogleFonts.cairo(
                              //       fontSize: 16,
                              //       fontWeight: FontWeight.bold,
                              //       color: ConstColors.darkBlue,
                              //     ),
                              //   ),
                              // ),
                              // const SizedBox(height: 10),
                              //
                              // Container(
                              //   decoration: BoxDecoration(
                              //     color: Colors.grey.shade100,
                              //     borderRadius: BorderRadius.circular(10),
                              //     border: Border.all(color: Colors.grey.shade300),
                              //   ),
                              //   padding: const EdgeInsets.all(12),
                              //   child: Column(
                              //     children: List.generate(volunteers.length * 2 - 1, (index) {
                              //       if (index.isEven) {
                              //         final volunteerIndex = index ~/ 2;
                              //         return Padding(
                              //           padding: const EdgeInsets.symmetric(vertical: 6),
                              //           child: Row(
                              //             children: [
                              //               const Icon(Icons.person, color: Colors.grey, size: 20),
                              //               const SizedBox(width: 10),
                              //               Text(
                              //                 volunteers[volunteerIndex],
                              //                 style: GoogleFonts.cairo(
                              //                   fontSize: 16,
                              //                   fontWeight: FontWeight.w600,
                              //                 ),
                              //               ),
                              //             ],
                              //           ),
                              //         );
                              //       } else {
                              //         return const Divider(height: 5, thickness: 0.5);
                              //       }
                              //     }),
                              //   ),
                              //
                              // ),
                              // عنوان المتطوعين
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "أسماء المتطوعون المشاركون بالمهمة",
                                  style: GoogleFonts.cairo(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: ConstColors.darkBlue,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),

// ⬇️ استبدلي هذا الجزء
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  children: model.volunteers.map((volunteer) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      child: Row(
                                        children: [
                                          // صورة أو أيقونة المتطوع
                                          CircleAvatar(
                                            backgroundColor: ConstColors.darkBlue,
                                            child: Text(
                                              volunteer.fullName[0], // الحرف الأول من الاسم
                                              style: const TextStyle(color: Colors.white),
                                            ),
                                          ),
                                          const SizedBox(width: 12),

                                          // معلومات المتطوع
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  volunteer.fullName,
                                                  style: GoogleFonts.cairo(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  volunteer.sector,
                                                  style: GoogleFonts.cairo(
                                                    fontSize: 14,
                                                    color: Colors.grey[600],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          // حالة المهمة
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: _getStatusColor(volunteer.taskStatus),
                                              borderRadius: BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              getTaskStatusText(volunteer.taskStatus),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } ,
              fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,

            ) ,

          );
        },
      ),
    );
  }


}
