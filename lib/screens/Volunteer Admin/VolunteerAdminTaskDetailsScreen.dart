// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import '../../constant/colors.dart';
//
// class TaskDetailsScreen extends StatefulWidget {
//   // final Task task;
//
//   const TaskDetailsScreen({super.key});
//
//   @override
//   State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
// }
//
// class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
//   // بيانات المهمة
//   String managerName = "أ. محمد علي"; // مثال، يمكن جلبه من task.managerName
//   List<String> volunteers = [
//     "سامي أحمد",
//     "ليلى حسين",
//     "مريم علي",
//     "كريم صالح",
//     "سامي أحمد",
//     "ليلى حسين",
//     "مريم علي",
//     "كريم صالح", "سامي أحمد",
//     "ليلى حسين",
//     "مريم علي",
//     "كريم صالح",
//   ]; // مثال قائمة المتطوعين
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         backgroundColor: Colors.grey.shade50,
//         appBar: AppBar(
//           title: Text(
//             'تفاصيل المهمة',
//             style: GoogleFonts.tajawal(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//               fontSize: 22,
//             ),
//           ),
//           centerTitle: true,
//           iconTheme: const IconThemeData(color: Colors.white),
//
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(15),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
//                 child: Column(
//                   children: [
//                     _buildInfoItem(
//                       icon: Icons.task_alt,
//                       label: "اسم المهمة",
//                       value: 'widget.task.name',
//                     ),
//                     const SizedBox(height: 20),
//                     _buildInfoItem(
//                       icon: Icons.admin_panel_settings,
//                       label: "اسم المدير",
//                       value: managerName,
//                     ),
//                     const SizedBox(height: 20),
//                     _buildInfoItem(
//                       icon: Icons.description,
//                       label: "وصف المهمة",
//                       value: 'widget.task.description',
//                     ),
//                     const SizedBox(height: 20),
//                     _buildInfoItem(
//                       icon: Icons.volunteer_activism,
//                       label: "عدد المتطوعين",
//                       value: volunteers.length.toString(),
//                     ),
//                     const SizedBox(height: 20),
//
//                     // قائمة المتطوعين
//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: Text(
//                         "المتطوعون المشاركون",
//                         style: GoogleFonts.tajawal(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: ConstColors.darkBlue,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//
//                     Container(
//                       constraints: const BoxConstraints(maxHeight: 200),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade100,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: Colors.grey.shade300),
//                       ),
//                       padding: const EdgeInsets.all(12),
//                       child: volunteers.isEmpty
//                           ? Center(
//                         child: Text(
//                           "لا يوجد متطوعين مشاركين حتى الآن",
//                           style: GoogleFonts.tajawal(
//                             fontSize: 14,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       )
//                           : ListView.separated(
//                         itemCount: volunteers.length,
//                         itemBuilder: (context, index) {
//                           return Row(
//                             children: [
//                               const Icon(Icons.person, color: Colors.grey, size: 20),
//                               const SizedBox(width: 10),
//                               Text(
//                                 volunteers[index],
//                                 style: GoogleFonts.tajawal(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ],
//                           );
//                         },
//                         separatorBuilder: (_, __) => const Divider(height: 15, thickness: 1),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoItem({
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, color: ConstColors.orange, size: 20),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 label,
//                 style: GoogleFonts.tajawal(
//                   color: ConstColors.darkBlue,
//                   fontSize: 16,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 value,
//                 style: GoogleFonts.tajawal(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 17,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
//
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constant/colors.dart';

class VolunteerAdminTaskDetailsScreen extends StatefulWidget {
  // final Task task;

  const VolunteerAdminTaskDetailsScreen({super.key});

  @override
  State<VolunteerAdminTaskDetailsScreen> createState() => _VolunteerAdminTaskDetailsScreenState();
}

class _VolunteerAdminTaskDetailsScreenState extends State<VolunteerAdminTaskDetailsScreen> {
  // بيانات المهمة
  String managerName = "أ. محمد علي"; // مثال، يمكن جلبه من task.managerName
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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          titleSpacing: 0, // مهم عشان يبدا العنوان من أقصى اليمين
          title: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(
              'تفاصيل المهمة',
              style: GoogleFonts.cairo(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
              textAlign: TextAlign.right,
            ),
          ),
          centerTitle: false, // يبعد العنوان عن المنتصف
          // iconTheme: const IconThemeData(color: Colors.white),
          // backgroundColor: ConstColors.orange, // مثلا لو بدك لون ثابت
          // shape: const RoundedRectangleBorder(
          //   borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
          // ),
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
                    _buildInfoItem(
                      icon: Icons.flag,
                      label: "البرنامج الذي أٌضيفت المهمة له",
                      value: "برنامج كفالة طالب علم ",
                    ),
                    const SizedBox(height: 20),
                    _buildInfoItem(
                      icon: Icons.admin_panel_settings,
                      label: "اسم المدير الذي أضاف المهمة",
                      value: managerName,
                    ),
                    const SizedBox(height: 20),

                    _buildInfoItem(
                      icon: Icons.task_alt,
                      label: "اسم المهمة",
                      value: 'توجيه دورة  ',
                    ),
                    const SizedBox(height: 20),
                    _buildInfoItem(
                      icon: Icons.description,
                      label: "وصف المهمة",
                      value: 'تسجيل حضور الطلاب الموجودين بالقاعات',
                    ),
                    const SizedBox(height: 20),
                    _buildInfoItem(
                      icon: Icons.people_outline,
                      label: " عدد المتطوعين المشاركين بالمهمة",
                      value: volunteers.length.toString(),
                    ),
                    const SizedBox(height: 20),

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

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      padding: const EdgeInsets.all(12),
                      // حذف maxHeight عشان يكون ارتفاعه حسب المحتوى
                      // child: volunteers.isEmpty
                      //     ? Center(
                      //   child: Text(
                      //     "لا يوجد متطوعين مشاركين حتى الآن",
                      //     style: GoogleFonts.cairo(
                      //       fontSize: 14,
                      //       color: Colors.grey,
                      //     ),
                      //   ),
                      // )
                      //     : Column(
                      //   children: List.generate(volunteers.length, (index) {
                      //     return Padding(
                      //       padding: const EdgeInsets.symmetric(vertical: 6),
                      //       child: Row(
                      //         children: [
                      //           const Icon(Icons.person, color: Colors.grey, size: 20),
                      //           const SizedBox(width: 10),
                      //           Text(
                      //             volunteers[index],
                      //             style: GoogleFonts.cairo(
                      //               fontSize: 16,
                      //               fontWeight: FontWeight.w600,
                      //             ),
                      //           ),
                      //
                      //         ],
                      //       ),
                      //     );
                      //   }),
                      // ),
                      child: volunteers.isEmpty
                          ? Center(
                        child: Text(
                          "لا يوجد متطوعين مشاركين حتى الآن",
                          style: GoogleFonts.cairo(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      )
                          : Column(
                        children: List.generate(volunteers.length * 2 - 1, (index) {
                          if (index.isEven) {
                            final volunteerIndex = index ~/ 2;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  const Icon(Icons.person, color: Colors.grey, size: 20),
                                  const SizedBox(width: 10),
                                  Text(
                                    volunteers[volunteerIndex],
                                    style: GoogleFonts.cairo(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return const Divider(height: 5, thickness: 0.5);
                          }
                        }),
                      ),

                    ),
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
        Icon(icon, color: ConstColors.orange, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.cairo(
                  color: ConstColors.darkBlue,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: GoogleFonts.cairo(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
