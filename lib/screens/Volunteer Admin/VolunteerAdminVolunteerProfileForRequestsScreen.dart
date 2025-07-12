// // // // import 'package:flutter/material.dart';
// // // // import 'package:kccd_web/constant/colors.dart';
// // // // import 'package:kccd_web/component/card_component.dart';
// // // //
// // // // import '../../component/button_component.dart';
// // // // import '../../constant/strings.dart'; // تأكد من تعديل المسار حسب مشروعك
// // // //
// // // // class VolunteerProfileScreen extends StatelessWidget {
// // // //   final String name = "أحمد محمد";
// // // //   final String email = "ahmed@gmail.com";
// // // //   final String phone = "0987654321";
// // // //   final String sector = " 1";
// // // //   final String qualifications =
// // // //       "بكالوريوس في علوم الحاسوب, ماجستير في الذكاء الاصطناعي";
// // // //   final String skills = "برمجة Flutter, إدارة المشاريع, التصميم الجرافيكي";
// // // //   final String address = "دمشق - المزة - شارع الجامعة";
// // // //   final String experiences =
// // // //       "مطور Flutter في شركة X (2020-2022)\nمدير مشاريع في شركة Y (2022-2023)";
// // // //   final String volunteerField = "دورات الكبار";
// // // //
// // // //   const VolunteerProfileScreen({super.key});
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     final List<Map<String, String>> taskData = [
// // // //       {
// // // //         "name": "تدريب على البرمجة",
// // // //         "type": "عام ",
// // // //         "date": "2024-06-15",
// // // //       },
// // // //       {
// // // //         "name": "توزيع مساعدات",
// // // //         "type": " عام",
// // // //         "date": "2024-05-20",
// // // //       },
// // // //       {
// // // //         "name": "كشف عائلة ",
// // // //         "type": "كشف",
// // // //         "date": "2024-04-10",
// // // //       },
// // // //     ];
// // // //     return Directionality(
// // // //       textDirection: TextDirection.rtl,
// // // //
// // // //       child: Scaffold(
// // // //         appBar: AppBar(
// // // //           // title: const Text("الملف الشخصي"),
// // // //           // centerTitle: true,
// // // //           // backgroundColor: ConstColors.darkBlue,
// // // //           actions: [
// // // //
// // // //             Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //               child: Center(
// // // //                 child: Row(
// // // //                   children: [
// // // //                     Padding(
// // // //                       padding: const EdgeInsets.all(8.0),
// // // //                       child: customButton(
// // // //
// // // //
// // // //                         icon: Icons.close,
// // // //
// // // //                         text: ConstStrings.Refusal,
// // // //                         color: Colors.white,
// // // //                         onPressed:(){},
// // // //                         textColor:Colors.red ,
// // // //                         iconColor:Colors.red ,
// // // //                       ),
// // // //                     ),
// // // //                     Padding(
// // // //                       padding: const EdgeInsets.all(8.0),
// // // //                       child: customButton(
// // // //                         icon: Icons.check,
// // // //
// // // //                         text: ConstStrings.Acceptance,
// // // //                         color: Colors.white,
// // // //                         onPressed:(){},
// // // //                         iconColor: Colors.green,
// // // //                         textColor: Colors.green,
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //
// // // //           ],
// // // //
// // // //         ),
// // // //         body: SingleChildScrollView(
// // // //           padding: const EdgeInsets.all(16),
// // // //           child: Directionality(
// // // //             textDirection: TextDirection.rtl,
// // // //             child: Column(
// // // //               children: [
// // // //                 // البطاقات الرئيسية
// // // //                 Row(
// // // //                   children: [
// // // //                     Expanded(
// // // //                       child: buildInfoCard(
// // // //                         title: "المعلومات الأساسية",
// // // //                         icon: Icons.person,
// // // //                         children: [
// // // //                           buildInfoRow(Icons.person, "الاسم", name),
// // // //                           buildInfoRow(Icons.email, "البريد الإلكتروني", email),
// // // //                           buildInfoRow(Icons.phone, "رقم الهاتف", phone),
// // // //                           buildInfoRow(Icons.work, "القطاع", sector),
// // // //                           buildInfoRow(Icons.work, "القطاع", sector),
// // // //                         ],
// // // //                       ),
// // // //                     ),
// // // //                     const SizedBox(width: 16),
// // // //                     Expanded(
// // // //                       child: Column(
// // // //                         children: [
// // // //                           buildInfoCard(
// // // //                             title: "المؤهلات الدراسية",
// // // //                             icon: Icons.school,
// // // //                             children: [
// // // //                               buildInfoRow(Icons.library_books, "المؤهلات", qualifications),
// // // //                             ],
// // // //                           ),
// // // //                           const SizedBox(height: 20),
// // // //
// // // //                           buildInfoCard(
// // // //                             title: "معلومات إضافية",
// // // //                             icon: Icons.info,
// // // //                             children: [
// // // //                               buildInfoRow(Icons.home, "عنوان السكن", address),
// // // //                               buildInfoRow(
// // // //                                   Icons.volunteer_activism, "المجال التطوعي", volunteerField),
// // // //                             ],
// // // //                           ),
// // // //                         ],
// // // //
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //
// // // //                 const SizedBox(height: 16),
// // // //                 buildInfoCard(
// // // //                   title: "المهارات والخبرات",
// // // //                   icon: Icons.star,
// // // //                   children: [
// // // //                     buildInfoRow(Icons.build, "المهارات", skills),
// // // //                     buildInfoRow(
// // // //                         Icons.work_history, "الخبرات السابقة", experiences),
// // // //                   ],
// // // //                 ),
// // // //
// // // //                 const SizedBox(height: 16),
// // // //
// // // //                 const SizedBox(height: 32),
// // // //                 Text(
// // // //                   "المهام التطوعية المنجزة",
// // // //                   style: TextStyle(
// // // //                     fontSize: 18,
// // // //                     fontWeight: FontWeight.bold,
// // // //                     color: ConstColors.darkBlue,
// // // //                   ),
// // // //                 ),
// // // //                 const SizedBox(height: 12),
// // // //
// // // //                 GridView.builder(
// // // //                   shrinkWrap: true, // ضروري لأنه داخل ScrollView
// // // //                   physics: NeverScrollableScrollPhysics(), // لمنع Scroll داخلي
// // // //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
// // // //                     crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 1,
// // // //                     crossAxisSpacing: 12,
// // // //                     mainAxisSpacing: 12,
// // // //                     childAspectRatio: 2.5,
// // // //                   ),
// // // //                   itemCount: taskData.length,
// // // //                   itemBuilder: (context, index) {
// // // //                     final task = taskData[index];
// // // //                     return Card(
// // // //                       elevation: 3,
// // // //                       shape: RoundedRectangleBorder(
// // // //                         borderRadius: BorderRadius.circular(12),
// // // //                       ),
// // // //                       child: Padding(
// // // //                         padding: const EdgeInsets.all(12),
// // // //                         child: Column(
// // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // //                           children: [
// // // //                             Text(
// // // //                               task["name"] ?? "",
// // // //                               style: TextStyle(
// // // //                                 fontSize: 16,
// // // //                                 fontWeight: FontWeight.bold,
// // // //                                 color: ConstColors.darkBlue,
// // // //                               ),
// // // //                             ),
// // // //                             const SizedBox(height: 6),
// // // //                             Row(
// // // //                               children: [
// // // //                                 Icon(Icons.category, size: 16, color: ConstColors.orange),
// // // //                                 const SizedBox(width: 4),
// // // //                                 Text(task["type"] ?? ""),
// // // //                               ],
// // // //                             ),
// // // //                             const SizedBox(height: 4),
// // // //                             Row(
// // // //                               children: [
// // // //                                 Icon(Icons.date_range, size: 16, color: ConstColors.orange),
// // // //                                 const SizedBox(width: 4),
// // // //                                 Text(task["date"] ?? ""),
// // // //                               ],
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     );
// // // //                   },
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   // صورة الملف الشخصي
// // // //
// // // //   // // بطاقة المعلومات
// // // //   // Widget _buildInfoCard({
// // // //   //   required String title,
// // // //   //   required IconData icon,
// // // //   //   required List<Widget> children,
// // // //   // }) {
// // // //   //   return Card(
// // // //   //     child: Padding(
// // // //   //       padding: const EdgeInsets.all(16),
// // // //   //       child: Column(
// // // //   //         crossAxisAlignment: CrossAxisAlignment.start,
// // // //   //         children: [
// // // //   //           Row(
// // // //   //             children: [
// // // //   //               Icon(icon, color: ConstColors.orange),
// // // //   //               const SizedBox(width: 8),
// // // //   //               Text(
// // // //   //                 title,
// // // //   //                 style: const TextStyle(
// // // //   //                   fontSize: 18,
// // // //   //                   fontWeight: FontWeight.bold,
// // // //   //                   color: ConstColors.darkBlue,
// // // //   //                 ),
// // // //   //               ),
// // // //   //             ],
// // // //   //           ),
// // // //   //           const Divider(height: 20),
// // // //   //           ...children,
// // // //   //         ],
// // // //   //       ),
// // // //   //     ),
// // // //   //   );
// // // //   // }
// // // //   //
// // // //   // // صف معلومات فردي
// // // //   // Widget _buildInfoRow(IconData icon, String label, String value) {
// // // //   //   return Padding(
// // // //   //     padding: const EdgeInsets.only(bottom: 12),
// // // //   //     child: Row(
// // // //   //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //   //       children: [
// // // //   //         Icon(icon, size: 20, color: ConstColors.darkBlue),
// // // //   //         const SizedBox(width: 8),
// // // //   //         Expanded(
// // // //   //           child: Column(
// // // //   //             crossAxisAlignment: CrossAxisAlignment.start,
// // // //   //             children: [
// // // //   //               Text(
// // // //   //                 label,
// // // //   //                 style: const TextStyle(
// // // //   //                   fontWeight: FontWeight.bold,
// // // //   //                   color: Colors.grey,
// // // //   //                 ),
// // // //   //               ),
// // // //   //               const SizedBox(height: 4),
// // // //   //               Text(
// // // //   //                 value,
// // // //   //                 style: const TextStyle(fontSize: 15),
// // // //   //               ),
// // // //   //             ],
// // // //   //           ),
// // // //   //         ),
// // // //   //       ],
// // // //   //     ),
// // // //   //   );
// // // //   // }
// // // // }
//
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_web/bloc/GetVolunteerRequestByID%20cubit/GetVolunteerRequestByID_cubit.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../bloc/AcceptVolunteerRequest cubit/AcceptVolunteerRequest_cubit.dart';
import '../../bloc/AcceptVolunteerRequest cubit/AcceptVolunteerRequest_state.dart';
import '../../bloc/GetAllVolunteerRequests cubit/GetAllVolunteerRequests_cubit.dart';
import '../../bloc/GetVolunteerRequestByID cubit/GetVolunteerRequestByID_state.dart';
import '../../bloc/RejectVolunteerRequest cubit/RejectVolunteerRequest_cubit.dart';
import '../../bloc/RejectVolunteerRequest cubit/RejectVolunteerRequest_state.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';
import '../../component/button_component.dart';
import '../../constant/strings.dart';

class VolunteerAdminVolunteerProfileForRequestsScreen extends StatelessWidget {
   final VoidCallback? onBack;

  const VolunteerAdminVolunteerProfileForRequestsScreen({super.key, this.onBack});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetVolunteerRequestByIDCubit()..getVolunteerRequestByID(),
      child:  BlocConsumer<GetVolunteerRequestByIDCubit,GetVolunteerRequestByIDStates>(
        listener: (context, state) {

        },
          builder: (context, state) {
            if (state is GetVolunteerRequestByIDSuccessState) {
              final model = GetVolunteerRequestByIDCubit.get(context).VolunteerRequestByIDModel;
              final selectedProgramsProvider =
              _SelectedProgramsProvider(model.programs.map((e) => e.id).toList());
              return Directionality(
                textDirection: TextDirection.rtl,
                child: Scaffold(
                    appBar: AppBar(
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {

                          if (onBack != null) {
                            onBack!(); // 🔁 استدعاء الدالة لحتى تحدث الصفحة السابقة
                          }
                          Navigator.of(context).pop();
                        },
                      ),
                      title: const Text("الملف الشخصي", style: TextStyle(fontSize: 20)),
                      actions: [




            Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Center(
                            child: Row(
                              children: [
                                if (model.status == 'pending')
                                  BlocProvider(
                                    create: (BuildContext context) => RejectVolunteerRequestCubit(),
                                    child: BlocConsumer<RejectVolunteerRequestCubit, RejectVolunteerRequestState>(
                                      listener: (context, state) {
                                        if (state is RejectVolunteerRequestSuccessState) {
                                          Navigator.of(context).pop();
                                          final rejectModel = RejectVolunteerRequestCubit.get(context).rejectVolunteerRequestModel;
                                          if (rejectModel != null) {
                                            showTopLeftSnackbar(context, rejectModel.message);
                                          }
                                        } else if (state is RejectVolunteerRequestErrorState) {
                                          showTopLeftSnackbar(context, '${state.error}', isError: true);
                                        }
                                      },
                                      builder: (context, state) {
                                        final TextEditingController refusalReasonController = TextEditingController();
                                        final _formKey = GlobalKey<FormState>();
                                        return Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: customButton(
                                            icon: Icons.close,
                                            text: ConstStrings.Refusal,
                                            color: Colors.white,
                                            textColor: Colors.red,
                                            iconColor: Colors.red,
                                            onPressed: () {
                                              showCustomDialog(
                                                customWidth: 500,
                                                customHeight: 400,
                                                context: context,
                                                title: "رفض طلب تطوع",
                                                contentBuilder: (setStateDialog) {
                                                  return [
                                                    Form(
                                                      key: _formKey,
                                                      child: Column(
                                                        children: [
                                                          const SizedBox(height: 8),
                                                          Text("يرجى كتابة سبب رفض طلب التطوع:", style: TextStyle(color: Colors.grey[600])),
                                                          const SizedBox(height: 20),
                                                          TextFormField(
                                                            controller: refusalReasonController,
                                                            maxLines: null,
                                                            keyboardType: TextInputType.multiline,
                                                            decoration: InputDecoration(
                                                              labelText: "سبب الرفض",
                                                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                            ),
                                                            validator: (value) {
                                                              if (value == null || value.trim().isEmpty) {
                                                                return "الرجاء إدخال سبب الرفض";
                                                              }
                                                              return null;
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ];
                                                },
                                                primaryButtonText: "رفض الطلب",
                                                primaryButtonIcon: Icons.close,
                                                primaryButtonAction: () {
                                                  if (_formKey.currentState!.validate()) {
                                                    RejectVolunteerRequestCubit.get(context).rejectVolunteerRequest(
                                                      RejectionReason: refusalReasonController.text,
                                                    );
                                                  }
                                                },
                                                secondaryButtonText: "تراجع",
                                                secondaryButtonIcon: Icons.cancel,
                                                secondaryButtonAction: () {
                                                  Navigator.of(context).pop();
                                                },
                                              );
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                const SizedBox(width: 8),
                                if (model.status == 'pending'||model.status == 'rejected')
                                BlocProvider(
                                  create: (_) => AcceptVolunteerRequestCubit(),
                                  child: BlocConsumer<AcceptVolunteerRequestCubit, AcceptVolunteerRequestState>(
                                    listener: (context, state) {
                                      if (state is AcceptVolunteerRequestSuccessState) {
                                        Navigator.of(context).pop();
                                        showTopLeftSnackbar(context, state.message);
                                         // GetAllVolunteerRequestsCubit.get(context).getAllVolunteerRequests(status: 'pending');
                                      }

                                      // else if (state is AcceptVolunteerRequestSomeProgramsFullState) {
                                      //   Navigator.of(context).pop();
                                      //
                                      //   showCustomDialog(
                                      //     customWidth: 400,
                                      //     customHeight: 300,
                                      //     context: context,
                                      //     title: state.message,
                                      //     contentBuilder: (_) => [
                                      //       Text('البرامج الممتلئة :'),
                                      //       const SizedBox(height: 16),
                                      //       Wrap(
                                      //         spacing: 8,
                                      //         children: state.fullPrograms
                                      //             .map((p) => Chip(label: Text(p)))
                                      //             .toList(),
                                      //       ),
                                      //       const SizedBox(height: 20),
                                      //       Text(state.note),
                                      //
                                      //     ],
                                      //     primaryButtonText: "نعم",
                                      //     primaryButtonIcon: Icons.check,
                                      //     primaryButtonAction: () {
                                      //       AcceptVolunteerRequestCubit.get(context).acceptVolunteerRequest(
                                      //         // approvedPrograms: selectedProgramsProvider.selectedProgramIds
                                      //         // force: true,
                                      //         approvedPrograms: selectedProgramsProvider.selectedProgramIds
                                      //             .where((id) => !state.fullPrograms.contains(model.programs.firstWhere((p) => p.id == id).name))
                                      //             .toList(),
                                      //
                                      //       );
                                      //     },
                                      //     secondaryButtonText: "لا",
                                      //     secondaryButtonIcon: Icons.cancel,
                                      //     secondaryButtonAction: () {
                                      //       AcceptVolunteerRequestCubit.get(context).acceptVolunteerRequest(
                                      //         approvedPrograms: selectedProgramsProvider.selectedProgramIds,
                                      //         force: false,
                                      //       );
                                      //     },
                                      //   );
                                      // }
                                      else if (state is AcceptVolunteerRequestSomeProgramsFullState) {
                                        Navigator.of(context).pop();

                                        // 🟡 استخرج البرامج المفتوحة فقط
                                        final selectedAvailablePrograms = selectedProgramsProvider.selectedProgramIds
                                            .where((id) => !state.fullPrograms.contains(
                                          model.programs.firstWhere((p) => p.id == id).name,
                                        ))
                                            .toList();

                                        final availableProgramNames = model.programs
                                            .where((p) => selectedAvailablePrograms.contains(p.id))
                                            .map((p) => p.name)
                                            .toList();

                                        showCustomDialog(
                                          customWidth: 400,
                                          customHeight: 350,
                                          context: context,
                                          title: state.message,
                                          contentBuilder: (_) => [
                                            Text('البرامج الممتلئة:'),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 8,
                                              children: state.fullPrograms.map((p) => Chip(label: Text(p))).toList(),
                                            ),
                                            const SizedBox(height: 12),
                                            Text(state.note),
                                            const SizedBox(height: 12),
                                            Text('البرامج التي سيتم قبول المستخدم فيها:'),
                                            const SizedBox(height: 8),
                                            Wrap(
                                              spacing: 8,
                                              children: availableProgramNames.map((p) => Chip(label: Text(p))).toList(),
                                            ),
                                          ],
                                          primaryButtonText: "نعم",
                                          primaryButtonIcon: Icons.check,
                                          primaryButtonAction: () {
                                            AcceptVolunteerRequestCubit.get(context).acceptVolunteerRequest(
                                              approvedPrograms: selectedAvailablePrograms,
                                              force: true,
                                            );
                                          },
                                          secondaryButtonText: "لا",
                                          secondaryButtonIcon: Icons.cancel,
                                          secondaryButtonAction: () {
                                            AcceptVolunteerRequestCubit.get(context).acceptVolunteerRequest(
                                              approvedPrograms: selectedProgramsProvider.selectedProgramIds,
                                              force: false,
                                            );
                                          },
                                        );
                                      }

                                      else if (state is AcceptVolunteerRequestForceRejectedState) {
                                        Navigator.of(context).pop();

                                        showCustomDialog(
                                          customWidth: 400,
                                          customHeight: 300,
                                          context: context,
                                          title: state.message,
                                          contentBuilder: (_) => [
                                            Text(
                                              state.note?.trim().isNotEmpty == true
                                                  ? state.note!
                                                  : "لا توجد ملاحظة إضافية.",
                                              style: const TextStyle(color: Colors.black),
                                            ),
                                          ],

                                          primaryButtonText: "تم",
                                          primaryButtonIcon: Icons.check,
                                          primaryButtonAction: () {
                                            Navigator.of(context).pop();
                                          },
                                        );
                                      } else if (state is AcceptVolunteerRequestErrorState) {
                                        Navigator.of(context).pop();
                                        showTopLeftSnackbar(context, state.error, isError: true);
                                      }
                                    },
                                    builder: (context, state) {
                                      return Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: customButton(
                                          icon: Icons.check,
                                          text: "قبول",
                                          color: Colors.white,
                                          iconColor: Colors.green,
                                          textColor: Colors.green,
                                          onPressed: () {
                                            List<int> selectedPrograms = [];

                                            showCustomDialog(
                                              customWidth: 400,
                                              customHeight: 300,
                                              context: context,
                                              title: "قبول الطلب في البرامج المتاحة",
                                              contentBuilder: (setStateDialog) {
                                                if (model.programs.isEmpty) {
                                                  return [Text("هل تريد قبول الطلب في التطوع العام؟",
                                                  style: TextStyle(fontSize: 18,
                                                  fontWeight: FontWeight.w600),),
                                                  ];
                                                }

                                                return [
                                                  Wrap(
                                                    spacing: 8,
                                                    children: model.programs.map((program) {
                                                      final isSelected = selectedPrograms.contains(program.id);
                                                      return FilterChip(
                                                        label: Text(program.name),
                                                        selected: isSelected,
                                                        onSelected: (selected) {
                                                          setStateDialog(() {
                                                            if (selected) {
                                                              selectedPrograms.add(program.id);
                                                            } else {
                                                              selectedPrograms.remove(program.id);
                                                            }
                                                          });
                                                        },
                                                      );
                                                    }).toList(),
                                                  ),
                                                ];
                                              },
                                              primaryButtonText: "تم",
                                              primaryButtonIcon: Icons.check,
                                              primaryButtonAction: () {
                                                AcceptVolunteerRequestCubit.get(context).acceptVolunteerRequest(
                                                  approvedPrograms: selectedPrograms,
                                                );
                                              },
                                              secondaryButtonText: "إلغاء",
                                              secondaryButtonIcon: Icons.cancel,
                                              secondaryButtonAction: () => Navigator.of(context).pop(),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    // تابع باقي الكود كالمعتاد
       body: ConditionalBuilder(
                condition:  state is! GetVolunteerRequestByIDLoadingState,
                builder: (context) {
                  final model =GetVolunteerRequestByIDCubit.get(context).VolunteerRequestByIDModel;
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // //               // ✅ الصورة داخل بطاقة أنيقة
                        Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              children: [

                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    return Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(width: 20),


                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20),
                                            color: ConstColors.darkBlue,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(12),
                                              child: (model.personalImageUrl != null && model.personalImageUrl.isNotEmpty)
                                                  ? Image.network(
                                                model.personalImageUrl,
                                                width: 140,
                                                height: 140,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  // في حال الرابط موجود بس ما قدر يحمل الصورة (رابط غلط مثلًا)
                                                  return Image.asset(
                                                    'assets/images/freeProfail.jpg',
                                                    width: 140,
                                                    height: 140,
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                              )
                                                  : Image.asset(
                                                // في حال الرابط أصلاً null أو فاضي
                                                'assets/images/freeProfail.jpg',
                                                width: 140,
                                                height: 140,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                            ,
                                          ),
                                        ),

                                        const SizedBox(width: 50),
                                        // معلومات إضافية + الزر
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const SizedBox(height: 20),

                                              buildInfoRow(Icons.person, "الاسم الكامل",model.fullName),
                                              const SizedBox(height: 20),
                                              ElevatedButton.icon(
                                                onPressed: () async {
                                                  final url = Uri.parse(model.cvUrl);
                                                  if (await canLaunchUrl(url)) {
                                                    await launchUrl(url);
                                                  }
                                                },
                                                icon: const Icon(Icons.attach_file),
                                                label: const Text("عرض السيرة الذاتية"),
                                                style: ElevatedButton.styleFrom(
                                                  foregroundColor: ConstColors.orange,
                                                  backgroundColor: ConstColors.gray,
                                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),



                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  buildInfoCard(
                                    title: "المعلومات الأساسية",
                                    icon: Icons.person,
                                    children: [
                                      // buildInfoRow(Icons.person, "الاسم", "Ahmad Ahmad Ahmad"),
                                      buildInfoRow(Icons.person_outline, "اسم الأم", model.motherFullName),
                                      // buildInfoRow(Icons.email, "البريد الإلكتروني", model.),
                                      buildInfoRow(Icons.phone, "رقم الهاتف",model.phoneNumber),
                                      buildInfoRow(Icons.badge, "الجنس", model.gender),
                                      buildInfoRow(Icons.date_range, "تاريخ الميلاد", model.birthDate),
                                      buildInfoRow(Icons.cake, "العمر", model.age),
                                      buildInfoRow(Icons.credit_card, "الرقم الوطني", model.nationalId),
                                      buildInfoRow(Icons.home, "العنوان التفصيلي", model.detailedAddress),
                                      buildInfoRow(Icons.location_city, "مكان الولادة", model.placeOfBirth),

                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  buildInfoCard(
                                    title: "المهارات والخبرات",
                                    icon: Icons.star,
                                    children: [
                                      buildInfoRow(Icons.build, "المهارات", model.skills),
                                      // buildInfoRow(Icons.work, "الخبرات السابقة", model.), // أو اتركها فاضية إذا ما بدك
                                    ],
                                  ),

                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                children: [
                                  buildInfoCard(
                                    title: "المؤهلات الدراسية",
                                    icon: Icons.school,
                                    children: [
                                      buildInfoRow(Icons.school, "المستوى التعليمي", model.educationLevel),
                                      buildInfoRow(Icons.book, "الاختصاص", model.specialization),
                                      buildInfoRow(Icons.school_outlined, "المجال الدراسي", model.educationField),
                                      buildInfoRow(Icons.calendar_today, "السنة الدراسية", model.studyYear),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  buildInfoCard(
                                    title: "معلومات إضافية",
                                    icon: Icons.info_outline,
                                    children: [
                                      buildInfoRow(Icons.health_and_safety, "الحالة الصحية", model.healthStatus),
                                      buildInfoRow(Icons.coronavirus, "اسم المرض", model.diseaseName),
                                      buildInfoRow(Icons.history, "مدة التطوع السابقة", model.previousVolunteerDuration),
                                      buildInfoRow(Icons.access_time, "الأوقات المتاحة", model.availableTime),
                                      buildInfoRow(Icons.menu_book, "نبذة عن المتطوع", model.aboutYou),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),



                        if (model.programs.isNotEmpty&&(model.status == 'pending'||model.status == 'rejected'))
                          ...[
                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: "البرامج المراد الانضمام اليها",
                              icon: Icons.list_alt,
                              children: model.programs.map((program) {
                                return buildInfoRow(
                                    Icons.check_circle_outline,
                                    program.name,
                                    ''
                                  // "المتطوعين: ${program.actualVolunteers ?? 0}/${program.maxVolunteers ?? 'غير محدد'}",
                                );
                              }).toList(),
                            ),
                          ],
                        if (model.programs.isNotEmpty&&model.status == 'accepted')
                          ...[
                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: "البرامج التي تم الانضمام اليها",
                              icon: Icons.list_alt,
                              children: model.programs.map((program) {
                                return buildInfoRow(
                                    Icons.check_circle_outline,
                                    program.name,
                                    ''
                                  // "المتطوعين: ${program.actualVolunteers ?? 0}/${program.maxVolunteers ?? 'غير محدد'}",
                                );
                              }).toList(),
                            ),
                          ],

                        if (model.rejection_reason != null && model.rejection_reason.isNotEmpty )
                          ...[
                            const SizedBox(height: 20),
                            buildInfoCard(
                              title: " سبب رفض الطلب ",
                              icon: Icons.warning_amber_outlined,
                              children: [
                                buildInfoRow(Icons.warning_amber_outlined, "سبب الرفض", model.rejection_reason),
                              ],
                            ),
                          ],




                      ],
                    ),
                  );
                },
                fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,


              ),

                ),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          }


      ),
    );
  }




}



class _SelectedProgramsProvider extends ChangeNotifier {
  List<int> selectedProgramIds = [];

  _SelectedProgramsProvider(List<int> initialPrograms) {
    selectedProgramIds = List.from(initialPrograms);
  }

  void toggleProgram(int id) {
    if (selectedProgramIds.contains(id)) {
      selectedProgramIds.remove(id);
    } else {
      selectedProgramIds.add(id);
    }
    notifyListeners();
  }
}

