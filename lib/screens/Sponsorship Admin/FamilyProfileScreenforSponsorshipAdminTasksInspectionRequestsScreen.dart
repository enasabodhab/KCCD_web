import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/GetSponsorshipTaskByID cubit/GetSponsorshipTaskByID_cubit.dart';
import '../../bloc/GetSponsorshipTaskByID cubit/GetSponsorshipTaskByID_state.dart';
import '../../component/card_component.dart';
import '../../component/button_component.dart';
import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../models/GetSponsorshipTaskByID_model.dart';
import 'SponsorshipAdminEditFamilyInformationScreen.dart';

class FamilyFileScreen extends StatefulWidget {
  const FamilyFileScreen({super.key});

  @override
  State<FamilyFileScreen> createState() => _FamilyFileScreenState();
}

class _FamilyFileScreenState extends State<FamilyFileScreen> {
  // قائمة المتطوعين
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
  // void deleteVolunteer(int index) {
  //   setState(() {
  //     volunteers.removeAt(index);
  //   });
  // }
  String getTaskStatusText(String status) {
    switch (status) {
      case 'assigned':
        return 'قيد الانتظار';
      case 'in_progress':
        return 'قيد التنفيذ';
      case 'completed':
        return 'منفذة';
      default:
        return 'غير معروف';
    }
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetSponsorshipTaskByIDCubit()..getTaskByID(),
      child: BlocConsumer<GetSponsorshipTaskByIDCubit,GetSponsorshipTaskByIDState>(
        listener: (context, state) {

        },
        builder: (context, state) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child:ConditionalBuilder(
              condition:  state is! GetSponsorshipTaskByIDLoadingState,
              builder:(context) {
                final model =GetSponsorshipTaskByIDCubit.get(context).getSponsorshipTaskByIDModel;
                return  Scaffold(
                  appBar: AppBar(
                    title: const Text("تفاصيل مهمة الكشف", style: TextStyle(fontSize: 20)),
                  ),
                  body: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Expanded(
                              child: buildInfoCard(
                                title: ' تفاصيل مهمة الكشف',
                                icon: Icons.task,
                                children: [
                                  buildInfoRow(Icons.description, ConstStrings.TaskDescription, model.data.taskDescription),
                                  buildInfoRow(Icons.info_outline, 'حالة المهمة',getTaskStatusText(model.data.taskStatus)),
                                  buildInfoRow(Icons.date_range_outlined, 'تاريخ إنشاء طلب الكشف', model.data.assignedAt),
                                  buildInfoRow(Icons.date_range_outlined, 'التاريخ الأقصى لإنهاء المهمة', model.data.dueDate??'-'),
                                  if(model.data.taskStatus=="in_progress")

                                  buildInfoRow(Icons.date_range_outlined, 'تاريخ بدء تنفيذ المهمة', model.data.startedAt??'-'),
                                  if(model.data.taskStatus=="completed")

                                    buildInfoRow(Icons.date_range_outlined, 'تاريخ اكتمال تنفيذ المهمة', model.data.completedAt??'-'),
                                  buildInfoRow(Icons.note_alt_outlined, 'ملاحظات', model.data.notes??'-'),



                                ],
                              ),
                            ),
                            const SizedBox(width: 16),

                            Expanded(
                              child: buildInfoCard(
                                title: ConstStrings.FamilyInformation,
                                icon: Icons.family_restroom,
                                children: [
                                  buildInfoRow(Icons.people, 'نوع المهمة', model.data.taskType),

                                  if(model.data.classification!=null)
                                    buildInfoRow(Icons.people, 'تصنيف العائلة', model.data.classification??''),
                                  buildInfoRow(Icons.location_on, ConstStrings.sector, model.data.sectorName??'-'),

                                  buildInfoRow(Icons.person, ConstStrings.Guardian, model.data.trusteeInformation.threePartName),
                                  buildInfoRow(Icons.numbers, 'صلة القرابة',model.data.trusteeInformation.relationshipType),
                                  const Divider(),
                                  buildInfoRow(Icons.person, ConstStrings.Provider, model.data.sponsorInformation.threePartName),
                                  buildInfoRow(Icons.numbers, 'صلة القرابة',model.data.sponsorInformation.relationshipType),

                                  // const SizedBox(height: 55),

                                ],
                              ),
                            ),

                            // Expanded(
                            //   child: Column(
                            //     childre // buildInfoRow(Icons.family_restroom, 'صلة القرابة مع الأطفال', model.data.trusteeInformation.relationshipType),
                            //                                  n: [
                            //       buildInfoCard(
                            //         title: ConstStrings.ContactInformation,
                            //         icon: Icons.phone,
                            //         children: [
                            //           buildInfoRow(Icons.phone, ConstStrings.landlinePhoneNumber, "12345"),
                            //           buildInfoRow(Icons.call, ConstStrings.mobileNumberOfGuardian, "09876543"),
                            //         ],
                            //       ),
                            //       const SizedBox(height: 20),
                            //       buildInfoCard(
                            //         title: ConstStrings.ProviderAndGuardianInformation,
                            //         icon: Icons.people_outline,
                            //         children: [
                            //           buildInfoRow(Icons.person, ConstStrings.Provider, "أحمد العبد الله"),
                            //           buildInfoRow(Icons.people_alt_outlined, ConstStrings.ProviderKinship, "عم"),
                            //           buildInfoRow(Icons.person, ConstStrings.Guardian, "أحمد العبد الله"),
                            //           buildInfoRow(Icons.people_alt_outlined, ConstStrings.GuardianKinship, "عم"),
                            //         ],
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        //
                        // // buildInfoCard(
                        // //   title: 'المتطوعين لهذه المهمة',
                        // //   icon: Icons.people,
                        // //   children: [
                        // //     Table(
                        // //       border: TableBorder.all(color: Colors.grey.shade300),
                        // //       columnWidths: const {
                        // //         0: FlexColumnWidth(3),
                        // //         1: FlexColumnWidth(3),
                        // //         2: FlexColumnWidth(2),
                        // //         3: FlexColumnWidth(1),
                        // //       },
                        // //       children: [
                        // //         TableRow(
                        // //           decoration: BoxDecoration(color: ConstColors.darkBlue.withOpacity(0.1)),
                        // //           children: const [
                        // //             Padding(
                        // //               padding: EdgeInsets.all(8),
                        // //               child: Text('اسم المتطوع', style: TextStyle(fontWeight: FontWeight.bold)),
                        // //             ),
                        // //             Padding(
                        // //               padding: EdgeInsets.all(8),
                        // //               child: Text('القطاع', style: TextStyle(fontWeight: FontWeight.bold)),
                        // //             ),
                        // //             Padding(
                        // //               padding: EdgeInsets.all(8),
                        // //               child: Text('الجنس', style: TextStyle(fontWeight: FontWeight.bold)),
                        // //             ),
                        // //
                        // //           ],
                        // //         ),
                        // //         // استخدام بيانات المتطوعين من API
                        // //         if (model.data.volunteers.isEmpty)
                        // //           TableRow(
                        // //             children: [
                        // //               Padding(
                        // //                 padding: const EdgeInsets.all(16.0),
                        // //                 child: Text('لا يوجد متطوعين', style: TextStyle(color: Colors.grey[600])),
                        // //               ),
                        // //               Padding(
                        // //                 padding: const EdgeInsets.all(16.0),
                        // //                 child: Text('', style: TextStyle(color: Colors.grey[600])),
                        // //               ),
                        // //               Padding(
                        // //                 padding: const EdgeInsets.all(16.0),
                        // //                 child: Text('', style: TextStyle(color: Colors.grey[600])),
                        // //               ),
                        // //
                        // //             ],
                        // //           )
                        // //         else
                        // //           ...model.data.volunteers.asMap().entries.map((entry) {
                        // //             int idx = entry.key;
                        // //             VolunteerInfo volunteer = entry.value;
                        // //             return TableRow(
                        // //               decoration: idx.isEven ? BoxDecoration(color: Colors.grey[50]) : null,
                        // //               children: [
                        // //                 Padding(
                        // //                   padding: const EdgeInsets.all(8.0),
                        // //                   child: Text(volunteer.volunteerName),
                        // //                 ),
                        // //                 Padding(
                        // //                   padding: const EdgeInsets.all(8.0),
                        // //                   child: Text(volunteer.volunteerSector),
                        // //                 ),
                        // //                 Padding(
                        // //                   padding: const EdgeInsets.all(8.0),
                        // //                   child: Text(volunteer.volunteerGender),
                        // //                 ),
                        // //               ],
                        // //             );
                        // //           }).toList(),
                        // //       ],
                        // //     ),
                        // //   ],
                        // // ),
                        //
                        // buildInfoCard(
                        //   title: 'المتطوعين لهذه المهمة',
                        //   icon: Icons.people,
                        //   children: [
                        //     Table(
                        //       border: TableBorder.all(color: Colors.grey.shade300),
                        //       columnWidths: const {
                        //         0: FlexColumnWidth(3),
                        //         1: FlexColumnWidth(3),
                        //         2: FlexColumnWidth(2),
                        //         3: FlexColumnWidth(2), // عمود جديد للدور
                        //       },
                        //       children: [
                        //         TableRow(
                        //           decoration: BoxDecoration(color: ConstColors.darkBlue.withOpacity(0.1)),
                        //           children: const [
                        //             Padding(
                        //               padding: EdgeInsets.all(8),
                        //               child: Text('اسم المتطوع', style: TextStyle(fontWeight: FontWeight.bold)),
                        //             ),
                        //             Padding(
                        //               padding: EdgeInsets.all(8),
                        //               child: Text('القطاع', style: TextStyle(fontWeight: FontWeight.bold)),
                        //             ),
                        //             Padding(
                        //               padding: EdgeInsets.all(8),
                        //               child: Text('الجنس', style: TextStyle(fontWeight: FontWeight.bold)),
                        //             ),
                        //             Padding(
                        //               padding: EdgeInsets.all(8),
                        //               child: Text('الدور', style: TextStyle(fontWeight: FontWeight.bold)),
                        //             ),
                        //           ],
                        //         ),
                        //
                        //         // أولاً: إضافة المتطوع المسؤول عن الكشف
                        //         TableRow(
                        //           decoration: BoxDecoration(color: Colors.amber[50]), // لون مميز للمسؤول
                        //           children: [
                        //             Padding(
                        //               padding: const EdgeInsets.all(8.0),
                        //               child: Text(model.data.detectionResponsibleVolunteer.threePartName),
                        //             ),
                        //             Padding(
                        //               padding: const EdgeInsets.all(8.0),
                        //               child: Text(model.data.detectionResponsibleVolunteer.sector),
                        //             ),
                        //             Padding(
                        //               padding: const EdgeInsets.all(8.0),
                        //               child: Text(model.data.detectionResponsibleVolunteer.gender),
                        //             ),
                        //             Padding(
                        //               padding: const EdgeInsets.all(8.0),
                        //               child: Row(
                        //                 children: [
                        //                   Icon(Icons.star, color: Colors.amber, size: 16),
                        //                   SizedBox(width: 4),
                        //                   Text('مسؤول الكشف', style: TextStyle(color: Colors.amber[700])),
                        //                 ],
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //
                        //         // ثانياً: إضافة باقي المتطوعين
                        //         if (model.data.theRestOfVolunteerTeamMembers.isEmpty)
                        //           TableRow(
                        //             children: [
                        //               Padding(
                        //                 padding: const EdgeInsets.all(16.0),
                        //                 child: Text('لا يوجد متطوعين آخرين', style: TextStyle(color: Colors.grey[600])),
                        //               ),
                        //               Padding(
                        //                 padding: const EdgeInsets.all(16.0),
                        //                 child: Text('', style: TextStyle(color: Colors.grey[600])),
                        //               ),
                        //               Padding(
                        //                 padding: const EdgeInsets.all(16.0),
                        //                 child: Text('', style: TextStyle(color: Colors.grey[600])),
                        //               ),
                        //               Padding(
                        //                 padding: const EdgeInsets.all(16.0),
                        //                 child: Text('', style: TextStyle(color: Colors.grey[600])),
                        //               ),
                        //             ],
                        //           )
                        //         else
                        //           ...model.data.theRestOfVolunteerTeamMembers.entries.map((entry) {
                        //             VolunteerInfo volunteer = entry.value;
                        //             return TableRow(
                        //               decoration: BoxDecoration(color: Colors.grey[50]),
                        //               children: [
                        //                 Padding(
                        //                   padding: const EdgeInsets.all(8.0),
                        //                   child: Text(volunteer.threePartName),
                        //                 ),
                        //                 Padding(
                        //                   padding: const EdgeInsets.all(8.0),
                        //                   child: Text(volunteer.sector),
                        //                 ),
                        //                 Padding(
                        //                   padding: const EdgeInsets.all(8.0),
                        //                   child: Text(volunteer.gender),
                        //                 ),
                        //                 Padding(
                        //                   padding: const EdgeInsets.all(8.0),
                        //                   child: Text('عضو في الفريق', style: TextStyle(color: Colors.grey[600])),
                        //                 ),
                        //               ],
                        //             );
                        //           }).toList(),
                        //       ],
                        //     ),
                        //   ],
                        // ),
                        buildInfoCard(
                          title: 'المتطوعين لهذه المهمة',
                          icon: Icons.people,
                          children: [
                            Table(
                              border: TableBorder.all(color: Colors.grey.shade300),
                              columnWidths: const {
                                0: FlexColumnWidth(3),
                                1: FlexColumnWidth(3),
                                2: FlexColumnWidth(2),
                                3: FlexColumnWidth(2), // عمود جديد للدور
                              },
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(color: ConstColors.darkBlue.withOpacity(0.1)),
                                  children: const [
                                    Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Text('اسم المتطوع', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Text('القطاع', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Text('الجنس', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8),
                                      child: Text('الدور', style: TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),

                                // أولاً: إضافة المتطوع المسؤول عن الكشف
                                TableRow(
                                  decoration: BoxDecoration(color: Colors.amber[50]), // لون مميز للمسؤول
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(model.data.detectionResponsibleVolunteer.threePartName),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(model.data.detectionResponsibleVolunteer.sector),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(model.data.detectionResponsibleVolunteer.gender),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          Icon(Icons.star, color: Colors.amber, size: 16),
                                          SizedBox(width: 4),
                                          Text('مسؤول الكشف', style: TextStyle(color: Colors.amber[700])),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                // ثانياً: إضافة باقي المتطوعين
                                if (model.data.theRestOfVolunteerTeamMembers.isEmpty)
                                  TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text('لا يوجد متطوعين آخرين', style: TextStyle(color: Colors.grey[600])),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text('', style: TextStyle(color: Colors.grey[600])),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text('', style: TextStyle(color: Colors.grey[600])),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text('', style: TextStyle(color: Colors.grey[600])),
                                      ),
                                    ],
                                  )
                                else
                                  ...model.data.theRestOfVolunteerTeamMembers.asMap().entries.map((entry) {
                                    int index = entry.key;
                                    VolunteerInfo volunteer = entry.value;
                                    return TableRow(
                                      decoration: index.isEven ? BoxDecoration(color: Colors.grey[50]) : null,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(volunteer.threePartName),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(volunteer.sector),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text(volunteer.gender),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text('عضو في الفريق', style: TextStyle(color: Colors.grey[600])),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 80),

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
