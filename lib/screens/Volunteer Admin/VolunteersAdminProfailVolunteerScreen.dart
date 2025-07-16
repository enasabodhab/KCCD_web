
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';


import '../../Save_thing.dart';
import '../../bloc/AddVolunteerToProgram cubit/AddVolunteerToProgram_cubit.dart';
import '../../bloc/AddVolunteerToProgram cubit/AddVolunteerToProgram_state.dart';
import '../../bloc/DeleteVolunteerPermanently cubit/DeleteVolunteerPermanently_cubit.dart';
import '../../bloc/DeleteVolunteerPermanently cubit/DeleteVolunteerPermanently_state.dart';
import '../../bloc/GetVolunteerByID cubit/GetVolunteerByID_cubit.dart';
import '../../bloc/GetVolunteerByID cubit/GetVolunteerByID_state.dart';
import '../../bloc/GetVolunteerTasksForAdmin cubit/GetVolunteerTasksForAdmin_cubit.dart';
import '../../bloc/GetVolunteerTasksForAdmin cubit/GetVolunteerTasksForAdmin_state.dart';
import '../../bloc/RemoveVolunteerFromProgram cubit/RemoveVolunteerFromProgram_cubit.dart';
import '../../bloc/RemoveVolunteerFromProgram cubit/RemoveVolunteerFromProgram_state.dart';
import '../../component/card_component.dart';
import '../../component/components.dart';
import '../../component/dialog_component.dart';
import '../../component/tableComponents.dart';
import '../../constant/colors.dart';
import '../../component/button_component.dart';
import '../../constant/strings.dart';
import '../../models/GetVolunteerByID_model.dart';
import 'VolunteerAdminTaskDetailsScreen.dart';

class VolunteerAdminProfailVolunteerScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const VolunteerAdminProfailVolunteerScreen({super.key, this.onBack});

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
    return MultiBlocProvider(
      providers: [
        BlocProvider(
        create: (context) => GetVolunteerByIDCubit()..getVolunteerByID(),),
        BlocProvider(
          create: (context) => GetVolunteerTasksForAdminCubit()..getVolunteerTasksForAdmin(),),
      ],
      child: BlocConsumer<GetVolunteerByIDCubit,GetVolunteerByIDState>(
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
                      if (model.status == 'نشط'||model.status=='متطوع سابق')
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

                                            final List<ProgramOption> activePrograms = model.programs
                                                .where((program) => program.status == 'نشط')
                                                .map((program) => ProgramOption(program.name, program.id))
                                                .toList();
                                            // final List<ProgramOption> activePrograms = model.programs
                                            //     .where((program) =>
                                            // program.status == 'نشط' &&
                                            //     program.name != 'برنامج المتطوعين') // ✅ استثناء برنامج المتطوعين
                                            //     .map((program) => ProgramOption(program.name, program.id))
                                            //     .toList();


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
                                                         Text("يرجى كتابة سبب إزالة المتطوع من البرنامج:", style: TextStyle(color: Colors.grey[600])),
                                                        const SizedBox(height: 10),

                                                        TextFormField(
                                                          controller: reasonController,
                                                          maxLines: null,
                                                          keyboardType: TextInputType.multiline,
                                                          decoration: InputDecoration(
                                                            labelText: "سبب الإزالة",
                                                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                                            labelStyle: TextStyle(color: Colors.grey[600]),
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
                                          if (model.status == 'نشط'&&model.programs.where((e) => e.status == 'نشط').length <3 )
                                            const PopupMenuItem(
                                              value: 'add',
                                              child: Row(
                                                children: [
                                                  Text("إضافة لبرنامج آخر"),
                                                  SizedBox(width: 8),

                                                  Icon(Icons.add, color: Colors.blue),

                                                ],
                                              ),
                                            ),
                                          if (model.status == 'نشط')

                                            const PopupMenuItem(
                                            value: 'removeFromProgram',
                                            child: Row(
                                              children: [
                                                Text("إزالة من برنامج "),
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
                      // (model.status == 'نشط'||model.status=='متطوع سابق')  &&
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

                                      const SizedBox(height: 15),
                                    ],
                                  ))
                                      .toList(),
                                ),
                              ],


                            if (model.programs.isNotEmpty&&
                                // model.status != 'نشط'&&
                      model.programs.any((program) => program.status != 'نشط' && program.removalReason == null))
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

                            const SizedBox(height: 30),
                            const Align(
                              alignment: Alignment.centerRight,
                              child: Text('المهام التطوعية المنسوبة للمتطوع',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                                  color: ConstColors.darkBlue)),
                            ),
                            const SizedBox(height: 12),
                            BlocBuilder<GetVolunteerTasksForAdminCubit,GetVolunteerTasksForAdminState>(
                              builder: (context, state) {

                                return  ConditionalBuilder(
                                  condition:  state is! GetVolunteerTasksForAdminLoadingState,
                                  builder: (context) {
                                    final modelTask = GetVolunteerTasksForAdminCubit.get(context).getVolunteerTasksForAdminModel;
                                    if (modelTask.tasks.isEmpty) {
                                      return Center(
                                        child: Text(
                                          'لا يوجد مهام مسندة لهذا المتطوع',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      );
                                    }
                                    return Align(
                                      alignment: Alignment.centerRight,

                                      child: buildDynamicChildrenTable(
                                        headers: [
                                          headerCellForChildrenTable(ConstStrings.TaskName, Icons.task_outlined),
                                          headerCellForChildrenTable(ConstStrings.TaskDescription, Icons.task_outlined, width: 500),
                                          headerCellForChildrenTable('تاريخ المهمة', Icons.date_range_outlined),
                                          headerCellForChildrenTable(ConstStrings.TaskStatus, Icons.help_outline),
                                          headerCellForChildrenTable('الإجراء', Icons.remove_red_eye), // العمود الجديد
                                        ],

                                        data: modelTask.tasks.map((task) {
                                          return {
                                            'id': task.taskId.toString(), // أضفنا الآي دي هون

                                            'task': task.taskTitle ?? 'غير محدد',
                                            'age': task.taskDescription ?? 'بدون وصف',
                                            'grade': task.dueDate ?? 'لا يوجد تاريخ',
                                            'status': getTaskStatusText(task.status),
                                          };
                                        }).toList(),
                                        rowBuilder: (child) => [
                                          cellForChildrenTable(child['task']!),
                                          cellForChildrenTable(child['age']!, width: 500),
                                          cellForChildrenTable(child['grade']!),
                                          cellForChildrenTable(
                                            child['status']!,
                                            color: child['status'] == 'منفذة' ? Colors.green : Colors.red,
                                          ),
                                          Container(
                                            width: 170,
                                            child: TextButton(
                                              onPressed: () {
                                                saveThing.task_Id = int.tryParse(child['id'] ?? '0') ?? 0;

                                                Navigat_To(context,
                                                    VolunteerAdminTaskDetailsScreen());                                                print('عرض تفاصيل المهمة رقم ${child['number']}');
                                              },
                                              child: Text(
                                                'عرض التفاصيل...',
                                                // style: TextStyle(
                                                //   color: ConstColors.darkBlue,
                                                //   fontWeight: FontWeight.bold,
                                                // ),
                                              ),
                                            ),
                                          ),
                                        ],

                                      ),
                                    );


                                  },
                                  fallback:(contex)=>Center(child: CircularProgressIndicator(color: ConstColors.darkBlue ,)) ,


                                );


                              },
                            ),

                            const SizedBox(height: 80),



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
