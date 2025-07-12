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
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';


import '../../bloc/AddVolunteerToProgram cubit/AddVolunteerToProgram_cubit.dart';
import '../../bloc/AddVolunteerToProgram cubit/AddVolunteerToProgram_state.dart';
import '../../bloc/DeleteVolunteerPermanently cubit/DeleteVolunteerPermanently_cubit.dart';
import '../../bloc/DeleteVolunteerPermanently cubit/DeleteVolunteerPermanently_state.dart';
import '../../bloc/GetVolunteerByID cubit/GetVolunteerByID_cubit.dart';
import '../../bloc/GetVolunteerByID cubit/GetVolunteerByID_state.dart';
import '../../bloc/RemoveVolunteerFromProgram cubit/RemoveVolunteerFromProgram_cubit.dart';
import '../../bloc/RemoveVolunteerFromProgram cubit/RemoveVolunteerFromProgram_state.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../constant/colors.dart';
import '../../component/button_component.dart';
import '../../constant/strings.dart';
import '../../models/GetVolunteerByID_model.dart';

class VolunteerAdminProfailVolunteerScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const VolunteerAdminProfailVolunteerScreen({super.key, this.onBack});


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetVolunteerByIDCubit()..getVolunteerByID(),
      child:  BlocConsumer<GetVolunteerByIDCubit,GetVolunteerByIDStates>(
          listener: (context, state) {

          },
          builder: (context, state) {
            if (state is GetVolunteerByIDSuccessState) {
              final model = GetVolunteerByIDCubit.get(context).getVolunteerByIDModel;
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
                      if (model.status == 'نشط')
                        MultiBlocProvider(
                          providers: [
                            BlocProvider(create: (context) => AddVolunteerToProgramCubit()),
                            BlocProvider(create: (context) => RemoveVolunteerFromProgramCubit()),
                            BlocProvider(create: (context) => DeleteVolunteerPermanentlyCubit()),

                          ],
                          child: BlocConsumer<AddVolunteerToProgramCubit, AddVolunteerToProgramState>(
                            listener: (context, state) {
                              if (state is AddVolunteerToProgramSuccessState) {
                                Navigator.of(context).pop();
                                GetVolunteerByIDCubit.get(context).getVolunteerByID();
                                final Model = AddVolunteerToProgramCubit.get(context).addVolunteerToProgramModel;
                                if (Model != null) {
                                  showTopLeftSnackbar(context, Model.message);
                                }
                              } else if (state is AddVolunteerToProgramErrorState) {
                                showTopLeftSnackbar(context, '${state.error}', isError: true);
                              }
                            },
                            builder: (context, state) {
                              return BlocConsumer<RemoveVolunteerFromProgramCubit, RemoveVolunteerFromProgramState>(
                                listener: (context, state) {
                                  if (state is RemoveVolunteerFromProgramSuccessState) {
                                    Navigator.of(context).pop();
                                    GetVolunteerByIDCubit.get(context).getVolunteerByID();

                                    final Model = RemoveVolunteerFromProgramCubit.get(context).removeVolunteerFromProgramModel;
                                    if (Model != null) {
                                      showTopLeftSnackbar(context, Model.message);
                                    }
                                  } else if (state is RemoveVolunteerFromProgramErrorState) {
                                    showTopLeftSnackbar(context, '${state.error}', isError: true);
                                  }
                                },
                                builder: (context, state) {
                                  return  BlocConsumer<DeleteVolunteerPermanentlyCubit, DeleteVolunteerPermanentlyState>(
                                    listener: (context, state) {
                                      if (state is DeleteVolunteerPermanentlySuccessState) {
                                        Navigator.of(context).pop();
                                        GetVolunteerByIDCubit.get(context).getVolunteerByID();

                                        final Model = DeleteVolunteerPermanentlyCubit.get(context).deleteVolunteerPermanentlyModel;
                                        if (Model != null) {
                                          showTopLeftSnackbar(context, Model.message);
                                        }
                                      } else if (state is DeleteVolunteerPermanentlyErrorState) {
                                        showTopLeftSnackbar(context, '${state.error}', isError: true);
                                      }
                                    },
                                    builder: (context, state) {
                                      return  PopupMenuButton<String>(
                                        tooltip: 'إدارة المتطوع',
                                        onSelected: (value) {
                                          if (value == 'add') {
                                            final Map<String, int> allProgramsMap = {
                                              "برنامج كفالة طالب علم فقير": 2,
                                              "برنامج دورات الكبار": 3,
                                              "برنامج دورات الصغار": 4,
                                              "برنامج المكتبة": 5,
                                            };

                                            final Set<String> activePrograms = model.programs
                                                .where((p) => p.status == 'نشط')
                                                .map((p) => p.name)
                                                .toSet();

                                            final List<ProgramOption> availablePrograms = allProgramsMap.entries
                                                .where((entry) => !activePrograms.contains(entry.key))
                                                .map((entry) => ProgramOption(entry.key, entry.value))
                                                .toList();

                                            ProgramOption? selectedProgram;
                                            final _formKey = GlobalKey<FormState>();

                                            showCustomDialog(
                                              customWidth: 500,
                                              customHeight: 400,
                                              context: context,
                                              title: "إضافة المتطوع لبرنامج",
                                              contentBuilder: (setStateDialog) {
                                                return [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text("البرامج الحالية:", style: TextStyle(fontWeight: FontWeight.bold)),
                                                      const SizedBox(height: 8),
                                                      Text(activePrograms.join(", "), style: const TextStyle(color: Colors.grey)),
                                                      const SizedBox(height: 20),
                                                      Text(" اختر البرنامج الذي تريد إضافة المتطوع إليه :", style: TextStyle(color: Colors.grey[600])),
                                                      const SizedBox(height: 10),
                                                      Form(
                                                        key: _formKey,
                                                        child: DropdownButtonFormField<ProgramOption>(
                                                          value: selectedProgram,
                                                          items: availablePrograms.map((program) {
                                                            return DropdownMenuItem<ProgramOption>(
                                                              value: program,
                                                              child: Text(program.name),
                                                            );
                                                          }).toList(),
                                                          onChanged: (value) {
                                                            setStateDialog(() => selectedProgram = value);
                                                          },
                                                          decoration: InputDecoration(
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                          ),
                                                          validator: (value) =>
                                                          value == null ? 'الرجاء اختيار برنامج' : null,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ];
                                              },
                                              primaryButtonText: "إضافة",
                                              primaryButtonIcon: Icons.add,
                                              primaryButtonAction: () {
                                                if (_formKey.currentState!.validate()) {
                                                  AddVolunteerToProgramCubit.get(context).addVolunteerToProgram(
                                                    ProgramID: selectedProgram!.id,
                                                  );
                                                  print("إضافة المتطوع إلى برنامج ID: ${selectedProgram!.id}");
                                                }
                                              },
                                              secondaryButtonText: "تراجع",
                                              secondaryButtonIcon: Icons.cancel,
                                              secondaryButtonAction: () {
                                                Navigator.of(context).pop();
                                              },
                                            );
                                          }

                                          else if (value == 'removeFromProgram') {
                                            final _formKey = GlobalKey<FormState>();
                                            final TextEditingController reasonController = TextEditingController();

                                            // final List<ProgramOption> activePrograms = model.programs
                                            //     .where((program) => program.status == 'نشط')
                                            //     .map((program) => ProgramOption(program.name, program.id))
                                            //     .toList();
                                            final List<ProgramOption> activePrograms = model.programs
                                                .where((program) =>
                                            program.status == 'نشط' &&
                                                program.name != 'برنامج المتطوعين') // ✅ استثناء برنامج المتطوعين
                                                .map((program) => ProgramOption(program.name, program.id))
                                                .toList();


                                            ProgramOption? selectedProgram;

                                            showCustomDialog(
                                              customWidth: 500,
                                              customHeight: 450,
                                              context: context,
                                              title: "إزالة المتطوع من برنامج",
                                              contentBuilder: (setStateDialog) {
                                                return [
                                                  Form(
                                                    key: _formKey,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        const SizedBox(height: 8),
                                                        const Text("اختر البرنامج الذي تريد إزالة المتطوع منه:", style: TextStyle(fontWeight: FontWeight.bold)),
                                                        const SizedBox(height: 10),

                                                        DropdownButtonFormField<ProgramOption>(
                                                          decoration: InputDecoration(
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                          ),
                                                          items: activePrograms.map((program) {
                                                            return DropdownMenuItem<ProgramOption>(
                                                              value: program,
                                                              child: Text(program.name),
                                                            );
                                                          }).toList(),
                                                          onChanged: (value) {
                                                            setStateDialog(() => selectedProgram = value);
                                                          },
                                                          validator: (value) =>
                                                          value == null ? "الرجاء اختيار برنامج" : null,
                                                        ),

                                                        const SizedBox(height: 20),
                                                        const Text("يرجى كتابة سبب إزالة المتطوع من البرنامج:", style: TextStyle(color: Colors.grey)),
                                                        const SizedBox(height: 10),

                                                        TextFormField(
                                                          controller: reasonController,
                                                          maxLines: null,
                                                          keyboardType: TextInputType.multiline,
                                                          decoration: InputDecoration(
                                                            labelText: "سبب الإزالة",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                          ),
                                                          validator: (value) {
                                                            if (value == null || value.trim().isEmpty) {
                                                              return "الرجاء إدخال سبب الإزالة";
                                                            }
                                                            return null;
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ];
                                              },
                                              primaryButtonText: "تأكيد",
                                              primaryButtonIcon: Icons.check,
                                              primaryButtonAction: () {
                                                if (_formKey.currentState!.validate()) {
                                                  print("البرنامج المختار: ${selectedProgram!.name}");
                                                  print("ID المختار: ${selectedProgram!.id}");
                                                  print("سبب الإزالة: ${reasonController.text}");

                                                  RemoveVolunteerFromProgramCubit.get(context).removeVolunteerFromProgram(
                                                    ProgramID: selectedProgram!.id,
                                                    RemovalReason: reasonController.text,
                                                  );
                                                }
                                              },
                                              secondaryButtonText: "تراجع",
                                              secondaryButtonIcon: Icons.cancel,
                                              secondaryButtonAction: () {
                                                Navigator.of(context).pop();
                                              },
                                            );
                                          }

                                          else if (value == 'removeFromAssociation') {
                                            final _formKey = GlobalKey<FormState>();
                                            final TextEditingController reasonController = TextEditingController();

                                            showCustomDialog(
                                              customWidth: 500,
                                              customHeight: 400,
                                              context: context,
                                              title: " إزالة المتطوع من الجمعية",
                                              contentBuilder: (setStateDialog) {
                                                return [
                                                  Form(
                                                    key: _formKey,
                                                    child: Column(
                                                      children: [
                                                        const SizedBox(height: 8),
                                                        Text("يرجى كتابة سبب إزالة المتطوع من الجمعية:", style: TextStyle(color: Colors.grey[600])),
                                                        const SizedBox(height: 20),
                                                        TextFormField(
                                                          controller: reasonController,
                                                          maxLines: null,
                                                          keyboardType: TextInputType.multiline,
                                                          decoration: InputDecoration(
                                                            labelText: "سبب إزالة المتطوع من الجمعية",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                          ),
                                                          validator: (value) {
                                                            if (value == null || value.trim().isEmpty) {
                                                              return "الرجاء إدخال سبب إزالة المتطوع من الجمعية";
                                                            }
                                                            return null;
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ];
                                              },
                                              primaryButtonText: "تأكيد",
                                              primaryButtonIcon: Icons.check,
                                              primaryButtonAction: () {
                                                if (_formKey.currentState!.validate()) {
                                                  print("سبب الإزالة: ${reasonController.text}");
                                                  DeleteVolunteerPermanentlyCubit.get(context).deleteVolunteerPermanently(
                                                      RemovalReason:  reasonController.text);
                                                }
                                              },
                                              secondaryButtonText: "تراجع",
                                              secondaryButtonIcon: Icons.cancel,
                                              secondaryButtonAction: () {
                                                Navigator.of(context).pop();
                                              },
                                            );

                                          }
                                        },
                                        itemBuilder: (context) => [
                                          if (model.programs.where((e) => e.status == 'نشط').length <3 )
                                            const PopupMenuItem(
                                              value: 'add',
                                              child: Row(
                                                children: [
                                                  Text("إضافة لبرنامج آخر"),
                                                  SizedBox(width: 8),

                                                  Icon(Icons.add, color: Colors.black),

                                                ],
                                              ),
                                            ),
                                          if (model.programs.where((e) => e.status == 'نشط').length !=1)

                                            const PopupMenuItem(
                                            value: 'removeFromProgram',
                                            child: Row(
                                              children: [
                                                Text("إزالة من برنامج"),
                                                SizedBox(width: 8),

                                                Icon(Icons.remove_circle_outline, color: Colors.red),
                                              ],
                                            ),
                                          ),
                                          const PopupMenuItem(
                                            value: 'removeFromAssociation',
                                            child: Row(
                                              children: [
                                                Text("إزالة من الجمعية"),

                                                SizedBox(width: 8),

                                                Icon(Icons.delete_forever, color: Colors.red),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                    ],


                  ),

                  // تابع باقي الكود كالمعتاد
                  body: ConditionalBuilder(
                    condition:  state is! GetVolunteerByIDLoadingState,
                    builder: (context) {
                      final model =GetVolunteerByIDCubit.get(context).getVolunteerByIDModel;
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




                            if (model.programs.isNotEmpty && model.status == 'نشط')
                              ...[
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: "البرامج المنضم لها المتطوع",
                                  icon: Icons.list_alt,
                                  children: model.programs.map((program) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (program.status == 'نشط' && program.removalReason == null)

                                          buildInfoRow(Icons.check_circle_outline, program.name, ''),

                                      ],
                                    );
                                  }).toList(),
                                ),

                              ],
// ✅ عرض البرامج التي تم إزالة المتطوع منها مع سبب الإزالة (عند كونه "نشط")
                            if (model.programs.isNotEmpty &&
                                model.status == 'نشط' &&
                                model.programs.any((program) => program.status != 'نشط' && program.removalReason != null))
                              ...[
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: "البرامج التي تمت إزالة المتطوع منها",
                                  icon: Icons.remove_circle_outline,
                                  children: model.programs
                                      .where((program) => program.status != 'نشط' && program.removalReason != null)
                                      .map((program) => Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      buildInfoRow(Icons.cancel, program.name, 'سبب الإزالة:'+program.removalReason!),
                                      // const SizedBox(height: 4),
                                      // Padding(
                                      //   padding: const EdgeInsets.only(right: 30.0),
                                      //   child: Row(
                                      //     children: [
                                      //       const Icon(Icons.info_outline, size: 18, color: Colors.grey),
                                      //       const SizedBox(width: 6),
                                      //       Expanded(
                                      //         child: labeledText('سبب الإزالة من ${ program.name}',program.removalReason!),
                                      //
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      const SizedBox(height: 15),
                                    ],
                                  ))
                                      .toList(),
                                ),
                              ],


                            if (model.programs.isNotEmpty&&model.status != 'نشط')
                              ...[
                                const SizedBox(height: 20),

                                buildInfoCard(
                                  title: "البرامج التي تمت ازالة المتطوع منها ",
                                  icon: Icons.list_alt,
                                  children: model.programs.map((program) {
                                    return buildInfoRow(
                                      Icons.check_circle_outline,
                                      program.name,
                                      '',
                                    );
                                  }).toList(),
                                ),
                              ],

                            if (model.removalReason != null && model.removalReason.isNotEmpty )
                              ...[
                                const SizedBox(height: 20),
                                buildInfoCard(
                                  title: "  سبب  إزالة المتطوع من الجمعية",
                                  icon: Icons.warning_amber_outlined,
                                  children: [
                                    buildInfoRow(Icons.warning_amber_outlined, "سبب الإزالة", model.removalReason),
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


class ProgramOption {
  final String name;
  final int id;

  ProgramOption(this.name, this.id);

  @override
  String toString() => name;
}
